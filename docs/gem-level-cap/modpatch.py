import os, re, shutil
SRC = 'E:/DATA/Games/VHT/source/client/assets/modules/GemInlayModule.swf/scripts'
DST = 'E:/DATA/Games/VHT/ruffle/module-patches/GemInlayModule'
def load(rel):
    return open(os.path.join(SRC, rel), encoding='utf-8').read()
def save(rel, s):
    p = os.path.join(DST, rel); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, 'w', encoding='utf-8', newline='\n').write(s); print('wrote', rel)
def sub(s, old, new, n=1):
    c = s.count(old); assert c == n, (old, c); return s.replace(old, new)
def add_import(s, imp):
    if 'import %s;' % imp in s: return s
    return sub(s, '   import util.Globalization;', '   import %s;\n   import util.Globalization;' % imp)

# --- GemInlayManager: helpers
s = load('gemInlay/config/GemInlayManager.as')
s = sub(s, '   import game.manager.XmlManager;', '   import game.data.MainData;\n   import game.items.framework.items.Gem;\n   import game.items.framework.templates.Template_Gem;\n   import game.manager.XmlManager;\n   import game.xmlParsers.upgrade.UpgradeManager;')
s = sub(s, '''      public static function getBuyExpInfo''', '''      public static const LEVEL_CAP:int = 200;
      
      public static function levelCap(param1:Gem) : int
      {
         var _loc2_:int = int(Template_Gem(param1.template).maxLevel);
         var _loc3_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc3_ < _loc2_)
         {
            _loc2_ = _loc3_;
         }
         if(_loc2_ > LEVEL_CAP)
         {
            _loc2_ = LEVEL_CAP;
         }
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
         return _loc2_;
      }
      
      public static function totalExpForLevel(param1:Gem, param2:int) : Number
      {
         var _loc3_:XML = UpgradeManager.instance.getUpgradeInfoByID(Template_Gem(param1.template).upgradeID);
         var _loc4_:Number = 0;
         var _loc5_:int = 2;
         while(_loc5_ <= param2)
         {
            _loc4_ += Number(_loc3_.attribute("lv_" + _loc5_));
            _loc5_++;
         }
         return _loc4_;
      }
      
      public static function capTip(param1:Gem) : String
      {
         return " (Lv tối đa = cấp nhân vật, tối đa " + LEVEL_CAP + ": Lv." + levelCap(param1) + ")";
      }
      
      public static function getBuyExpInfo''')
save('gemInlay/config/GemInlayManager.as', s)

# --- views: "== maxLevel" -> ">= levelCap"
for rel, names in [('gemInlay/view/mc/BagEquipList.as', ['this.gem', '_loc3_', '_loc4_']),
                   ('gemInlay/view/mc/EquipedList.as', ['this.gem', '_loc3_', '_loc4_']),
                   ('gemInlay/view/mc/GemBagPanel.as', ['this.gem'])]:
    s = load(rel)
    for v in names:
        s = sub(s, 'if(%s.level == Template_Gem(%s.template).maxLevel)' % (v, v), 'if(%s.level >= GemInlayManager.levelCap(%s))' % (v, v))
    s = re.sub(r'(ItemQualityInfo\.getQualityColor\((this\.gem|_loc[34]_)\.quality\),12\) \+ Globalization\.getString\("gem\.(?:2|10)"\))',
               lambda m: m.group(1) + ' + GemInlayManager.capTip(%s)' % m.group(2), s)
    s = add_import(s, 'gemInlay.config.GemInlayManager')
    save(rel, s)

# --- PourExpWindow
rel = 'gemInlay/view/PourExpWindow.as'; s = load(rel)
s = sub(s, '''         var _loc5_:int = int(_loc3_.upgradeID);
         if(_loc4_ == _loc3_.maxLevel)''', '''         var _loc5_:int = int(_loc3_.upgradeID);
         var _loc17_:int = GemInlayManager.levelCap(_loc2_);
         if(_loc4_ >= _loc17_)''')
s = sub(s, '         if(_loc4_ < _loc3_.maxLevel)', '         if(_loc4_ < _loc17_)')
s = sub(s, 'this._pourBtn.setToolTip(Globalization.getString("gem.10"));', 'this._pourBtn.setToolTip(Globalization.getString("gem.10") + GemInlayManager.capTip(_loc2_));')
s = add_import(s, 'gemInlay.config.GemInlayManager')
save(rel, s)

# --- GemInlayProxy: exp as Number (can pass 2^31), clamp + refund like the server
rel = 'gemInlay/proxy/GemInlayProxy.as'; s = load(rel)
s = sub(s, '         this._gem.exp += int(param1.data.cost_exp);',
           '         Object(this._gem).exp = Number(Object(this._gem).exp) + Number(param1.data.cost_exp);')
s = sub(s, '         this._gem.exp = int(param1.data.fuse_item);',
           '''         Object(this._gem).exp = Number(param1.data.fuse_item);
         if(Number(param1.data.gem_exp_refund) > 0)
         {
            MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + int(param1.data.gem_exp_refund);
         }''')
s = sub(s, '            this._gem.exp += this._tarGem.exp + this._tarGem.baseValue;',
           '''            _loc9_ = Number(Object(this._gem).exp) + Number(Object(this._tarGem).exp) + Number(this._tarGem.baseValue);
            _loc10_ = GemInlayManager.totalExpForLevel(this._gem,GemInlayManager.levelCap(this._gem));
            if(Template_Gem(this._gem.template).maxLevel > 1 && _loc9_ > _loc10_)
            {
               MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + int(_loc9_ - _loc10_);
               _loc9_ = _loc10_;
            }
            Object(this._gem).exp = _loc9_;''')
s = sub(s, '''         var _loc2_:BagsData = MainData.getInstance().bagData;
         if(param1.data == true)''', '''         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:BagsData = MainData.getInstance().bagData;
         if(param1.data == true)''')
s = add_import(s, 'gemInlay.config.GemInlayManager')
s = add_import(s, 'game.items.framework.templates.Template_Gem')
save(rel, s)
