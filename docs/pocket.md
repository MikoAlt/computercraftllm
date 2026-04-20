# pocket
Control the current pocket computer, adding or removing upgrades.

This API is only available on pocket computers. As such, you may use its presence to determine what kind of computer you are using:

```
if pocket then
  print("On a pocket computer")
else
  print("On something else")
end
```


Recipes
-------

**Pocket Computer**

!Pocket Computer

**Advanced Pocket Computer**

!Advanced Pocket Computer



* equipBack(): unequipBack()
  * Search the player's inventory for another upgrade, replacing the existing one with that item if found.: Remove the pocket computer's current upgrade.


[](#v:equipBack)equipBack()
Source

Search the player's inventory for another upgrade, replacing the existing one with that item if found.

This inventory search starts from the player's currently selected slot, allowing you to prioritise upgrades.

### Returns

1.  `boolean` If an item was equipped.
2.  `string` | nil The reason an item was not equipped.

[](#v:unequipBack)unequipBack()
Source

Remove the pocket computer's current upgrade.

### Returns

1.  `boolean` If the upgrade was unequipped.
2.  `string` | nil The reason an upgrade was not unequipped.