package game.modules.seaSoul.view.ui
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.seaSoul.SeaSoulData;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.manager.StarfishInfo;
   import game.xmlParsers.affix.AffixManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SeaSoulTipsInfo extends Sprite
   {
      
      private var _bg:UISkin;
      
      private var _tipsLabel:Label;
      
      public function SeaSoulTipsInfo()
      {
         super();
         this._bg = UIManager.getUISkin("info_bg");
         this._bg.width = 180;
         this.addChild(this._bg);
         var _loc1_:TextFormat = TextFormatLib.format_0x00FF00_12px;
         _loc1_.leading = 4;
         this._tipsLabel = new Label("",_loc1_);
         this._tipsLabel.x = 6;
         this._tipsLabel.y = 6;
         this._tipsLabel.width = 170;
         this._tipsLabel.wordWrap = true;
         this.addChild(this._tipsLabel);
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      private function setPosition(param1:Point) : void
      {
         this.x = param1.x;
         this.y = param1.y;
         if(param1.y + this.height > Core.stgH)
         {
            this.y = param1.y - this.height + 53;
         }
         if(param1.x + this.width > Core.stgW)
         {
            this.x = Core.stgW - this.width - 120;
         }
         this.x < 0 && (this.x = 0);
         this.y < 0 && (this.y = 0);
      }
      
      public function showStarProperty(param1:int, param2:int, param3:Point) : void
      {
         var _loc12_:int = 0;
         var _loc4_:SeaSoulData = MainData.getInstance().seaSoulData;
         var _loc5_:Array = _loc4_.allOpenStarfishIds;
         var _loc6_:PalaceInfo = SeaSoulManager.getPalaceInfoById(param1);
         if(!_loc6_)
         {
            return;
         }
         var _loc7_:Array = _loc6_.starfishIds;
         var _loc8_:int = _loc7_.indexOf(param2);
         _loc8_ = int(_loc8_ + 1);
         var _loc9_:StarfishInfo = SeaSoulManager.getStarfishInfoById(param2);
         var _loc10_:String = AffixManager.creatAffix(_loc9_.addPropertyId,_loc9_.addPropertyValue).print();
         var _loc11_:Boolean = _loc5_.indexOf(param2) != -1;
         if(_loc11_)
         {
            this._tipsLabel.htmlText = StringUtil.substitute(Globalization.getString("seaSoul.6"),_loc6_.palaceName,_loc8_,_loc10_);
         }
         else
         {
            _loc12_ = SeaSoulManager.getLightenStarfishCost(param2);
            this._tipsLabel.htmlText = StringUtil.substitute(Globalization.getString("seaSoul.7"),_loc6_.palaceName,_loc8_,_loc10_,_loc12_);
         }
         this._bg.height = this._tipsLabel.textHeight + 20;
         this.setPosition(param3);
         Core.topView.addChild(this);
      }
      
      public function showPalaceProperty(param1:int, param2:Point) : void
      {
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:StarfishInfo = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:SeaSoulData = MainData.getInstance().seaSoulData;
         var _loc4_:PalaceInfo = SeaSoulManager.getPalaceInfoById(param1);
         var _loc5_:String = Globalization.getString("seaSoul.5");
         if(_loc4_.sonPalaceEffect == 1)
         {
            _loc8_ = AffixManager.creatAffix(_loc4_.addPropertyId,_loc4_.addPropertyValue).print();
            if(_loc4_.addPropertyId >= 35 && _loc4_.addPropertyId <= 40)
            {
               _loc5_ += "<font color=\'#ff00ff\'>" + _loc8_ + "</font>\n";
            }
            else if(_loc4_.addPropertyId == 3 || _loc4_.addPropertyId == 4 || _loc4_.addPropertyId == 5)
            {
               _loc5_ += "<font color=\'#ff00ff\'>" + _loc8_ + "</font>\n";
            }
            else
            {
               _loc5_ += "<font color=\'#ffb932\'>" + _loc8_ + "</font>\n";
            }
         }
         var _loc6_:Array = _loc4_.starfishIds;
         for each(_loc7_ in _loc6_)
         {
            _loc9_ = SeaSoulManager.getStarfishInfoById(_loc7_);
            _loc5_ += "<font color=\'#ffb932\'>" + AffixManager.creatAffix(_loc9_.addPropertyId,_loc9_.addPropertyValue).print() + "</font>\n";
         }
         if(_loc4_.sonPalaceEffect != 1)
         {
            _loc10_ = _loc4_.sonPalaceEffect == 2 ? _loc4_.sonPalaceNormalSkillId : _loc4_.sonPalaceRageSkillId;
            _loc11_ = int(SkillAndBuffXMLManager.indexSkillType(_loc10_));
            if(_loc11_ == 1)
            {
               _loc5_ += StringUtil.substitute(Globalization.getString("seaSoul.33"),SkillAndBuffXMLManager.indexSkillName(_loc10_),SkillAndBuffXMLManager.indexSkillDes(_loc10_));
            }
            else
            {
               _loc5_ += StringUtil.substitute(Globalization.getString("seaSoul.34"),SkillAndBuffXMLManager.indexSkillName(_loc10_),SkillAndBuffXMLManager.indexSkillDes(_loc10_));
            }
         }
         this._tipsLabel.htmlText = _loc5_;
         this._bg.height = this._tipsLabel.textHeight + 20;
         this.setPosition(param2);
         Core.topView.addChild(this);
      }
      
      public function showAllProperty(param1:Point) : void
      {
         var _loc2_:SeaSoulData = null;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc13_:PalaceInfo = null;
         var _loc14_:StarfishInfo = null;
         _loc2_ = MainData.getInstance().seaSoulData;
         if(_loc2_.allOpenPalaceIds.length == 0 && _loc2_.allOpenStarfishIds.length == 0)
         {
            return;
         }
         var _loc3_:String = Globalization.getString("seaSoul.38") + "\n";
         var _loc4_:Dictionary = _loc2_.allGiftPropertyDic;
         var _loc5_:Dictionary = _loc2_.allNormalPropertyDic;
         for(_loc6_ in _loc4_)
         {
            if(_loc4_[_loc6_] != 0)
            {
               _loc3_ += "<font color=\'#ff00ff\'>" + AffixManager.creatAffix(_loc6_,_loc4_[_loc6_]).print() + "</font>\n";
            }
         }
         for(_loc7_ in _loc5_)
         {
            if(_loc5_[_loc7_] != 0)
            {
               _loc3_ += "<font color=\'#ffb932\'>" + AffixManager.creatAffix(_loc7_,_loc5_[_loc7_]).print() + "</font>\n";
            }
         }
         this._tipsLabel.htmlText = _loc3_;
         this._bg.height = this._tipsLabel.textHeight + 20;
         this.setPosition(param1);
         Core.topView.addChild(this);
      }
   }
}

