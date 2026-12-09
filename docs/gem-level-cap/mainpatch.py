src = 'E:/DATA/Games/VHT/source/client/Main/scripts/game/items/framework/items/Gem.as'
dst = 'E:/DATA/Games/VHT/ruffle/patches/game/items/framework/items/Gem.as'
import os
s = open(src, encoding='utf-8').read().replace('\r\n', '\n')
def sub(old, new):
    global s
    assert s.count(old) == 1, old
    s = s.replace(old, new)
sub('      protected var _exp:int;', '      protected var _exp:Number = 0;')
sub('      private var _levelExp:int;', '      private var _levelExp:Number = 0;')
sub('         var _loc2_:int = this.exp;\n         var _loc3_:int = 2;', '         var _loc2_:Number = this.exp;\n         var _loc3_:int = 2;')
sub('_loc2_ -= int(_loc1_.attribute("lv_" + _loc3_));', '_loc2_ -= Number(_loc1_.attribute("lv_" + _loc3_));')
sub('      public function get levelExp() : int', '      public function get levelExp() : Number')
sub('      public function get exp() : int', '      public function get exp() : Number')
sub('      public function set exp(param1:int) : void', '      public function set exp(param1:Number) : void')
os.makedirs(os.path.dirname(dst), exist_ok=True)
open(dst, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
