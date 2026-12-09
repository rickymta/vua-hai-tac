package game.modules.seaSoul.view.component
{
   import flash.display.Sprite;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class SeaSoulPreviewItem extends Sprite
   {
      
      private var _bg:UISkin;
      
      private var _split:UISkin;
      
      private var _palaceName:Label;
      
      private var _skillDesc:Label;
      
      public function SeaSoulPreviewItem()
      {
         super();
         this._bg = UIManager.getUISkin("bg_hero_normal");
         this._bg.width = 472;
         this.addChild(this._bg);
         this._split = UIManager.getUISkin("split_vertical_short");
         this._split.x = 97;
         this.addChild(this._split);
         this._palaceName = createLabel("",0,0,105,this,"center",TextFormatLib.format_0xFFB932_12px_center);
         this._skillDesc = createLabel("",110,6,350,this,"left",TextFormatLib.format_0xffb932_12px_verdana,null,false,true);
      }
      
      public function setLabelData(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:PalaceInfo = null;
         var _loc9_:int = 0;
         var _loc2_:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(param1);
         this._palaceName.text = _loc2_.palaceName;
         var _loc3_:Array = [];
         var _loc4_:Array = _loc2_.palaceIds;
         for each(_loc5_ in _loc4_)
         {
            _loc8_ = SeaSoulManager.getPalaceInfoById(_loc5_);
            if(_loc8_.sonPalaceEffect == 2)
            {
               _loc3_.push(_loc8_.sonPalaceNormalSkillId);
            }
            else if(_loc8_.sonPalaceEffect == 3)
            {
               _loc3_.push(_loc8_.sonPalaceRageSkillId);
            }
         }
         _loc6_ = "";
         for each(_loc7_ in _loc3_)
         {
            _loc9_ = int(SkillAndBuffXMLManager.indexSkillType(_loc7_));
            if(_loc9_ == 1)
            {
               _loc6_ += StringUtil.substitute(Globalization.getString("seaSoul.45"),SkillAndBuffXMLManager.indexSkillName(_loc7_),SkillAndBuffXMLManager.indexSkillDes(_loc7_)) + "\n";
            }
            else
            {
               _loc6_ += StringUtil.substitute(Globalization.getString("seaSoul.46"),SkillAndBuffXMLManager.indexSkillName(_loc7_),SkillAndBuffXMLManager.indexSkillDes(_loc7_)) + "\n";
            }
         }
         this._skillDesc.htmlText = _loc6_;
         this._bg.height = this._skillDesc.height + 12;
         this._split.height = this._bg.height;
         this._palaceName.y = (this._bg.height - 12) / 2;
      }
      
      public function get bg() : UISkin
      {
         return this._bg;
      }
   }
}

