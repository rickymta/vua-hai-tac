package game.modules.seaSoul.view.component
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.view.ui.SeaSoulTipsInfo;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PalaceItemMc extends Sprite
   {
      
      private var _id:int;
      
      private var _status:int;
      
      private var _lockImg:UISkin;
      
      private var _openImg:UISkin;
      
      private var _nextImg:UISkin;
      
      private var _nameLabel:Label;
      
      private var _skillLabel:Label;
      
      private var _selectBg:UISkin;
      
      public function PalaceItemMc()
      {
         super();
         this._selectBg = UIManager.getUISkin("focus_green");
         this._selectBg.setSize(200,48);
         this.addChild(this._selectBg);
         this._selectBg.visible = false;
         this._lockImg = UIManager.getUISkin("palaceLock");
         this._lockImg.y = 3;
         this.addChild(this._lockImg);
         this._lockImg.visible = false;
         this._openImg = UIManager.getUISkin("palaceActive");
         this._openImg.y = 6;
         this.addChild(this._openImg);
         this._openImg.visible = false;
         this._nextImg = UIManager.getUISkin("palaceNext");
         this._nextImg.y = 3;
         this.addChild(this._nextImg);
         this._nextImg.visible = false;
         this._nameLabel = new Label("",TextFormatLib.grey_14px);
         this._nameLabel.x = 45;
         this._nameLabel.y = 10;
         this.addChild(this._nameLabel);
         this._skillLabel = new Label("",TextFormatLib.format_0xFF00FF_12px);
         this._skillLabel.x = 45;
         this._skillLabel.y = 28;
         this.addChild(this._skillLabel);
         this.mouseChildren = false;
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onRollOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onRollOut);
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         if(this._id == 0)
         {
            return;
         }
         var _loc2_:PalaceInfo = SeaSoulManager.getPalaceInfoById(this._id);
         var _loc3_:Point = this.localToGlobal(new Point(40,45));
         SeaSoulManager.addPropertyTips.showPalaceProperty(this._id,_loc3_);
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         var _loc2_:SeaSoulTipsInfo = SeaSoulManager.addPropertyTips;
         _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
      }
      
      public function setData(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:String = null;
         this._id = param1;
         var _loc4_:PalaceInfo = SeaSoulManager.getPalaceInfoById(param1);
         this.updateStatus(param2);
         this._nameLabel.defaultTextFormat = param2 == 1 ? TextFormatLib.format_0xffb932_14px_verdana : TextFormatLib.grey_14px;
         this._nameLabel.text = "Lv." + (param3 + 1) + "    " + _loc4_.palaceName;
         if(_loc4_.sonPalaceEffect == 1)
         {
            this._skillLabel.visible = false;
            this._nameLabel.y = 10;
            return;
         }
         this._nameLabel.y = 2;
         this._skillLabel.y = 20;
         if(_loc4_.sonPalaceEffect == 2)
         {
            _loc5_ = SkillAndBuffXMLManager.indexSkillName(_loc4_.sonPalaceNormalSkillId);
         }
         else if(_loc4_.sonPalaceEffect == 3)
         {
            _loc5_ = SkillAndBuffXMLManager.indexSkillName(_loc4_.sonPalaceRageSkillId);
         }
         this._skillLabel.text = StringUtil.substitute(Globalization.getString("seaSoul.27"),_loc5_);
         this._skillLabel.visible = true;
      }
      
      public function updateStatus(param1:int) : void
      {
         this._lockImg.visible = param1 == 1 || param1 == 2 ? false : true;
         this._openImg.visible = param1 == 0 || param1 == 2 ? false : true;
         this._nextImg.visible = param1 == 1 || param1 == 0 ? false : true;
      }
      
      public function setBg(param1:Boolean) : void
      {
         this._selectBg.visible = param1;
      }
      
      public function get id() : int
      {
         return this._id;
      }
   }
}

