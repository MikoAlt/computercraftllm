# disk

Interact with disk drives (floppy disks, music discs).

## Disk Detection
```
isPresent(side)          -- Is there a disk?
hasData(side)            -- Does disk have data (not music)?
hasAudio(side)           -- Is it a music disc?
```

## Data Disks
```
getMountPath(side)       -- Get mount path (e.g., "disk")
getLabel(side)           -- Get disk label
setLabel(side, label)    -- Set label (nil to clear)
getID(side)              -- Get unique disk ID
```

## Music Discs
```
getAudioTitle(side)      -- Get song name (or false)
playAudio(side)          -- Play music disc
stopAudio(side)          -- Stop playback
```

## Ejecting
```
eject(side)              -- Eject disk from drive
```

## Example
```lua
if disk.isPresent("right") then
    if disk.hasAudio("right") then
        print("Playing: " .. disk.getAudioTitle("right"))
        disk.playAudio("right")
    else
        print("Mounted at: " .. disk.getMountPath("right"))
    end
end
```
