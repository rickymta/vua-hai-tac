package mmo.ui.control.infoMC
{
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.HeroSkillInfoADT;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroInfoMC extends UISprite
   {
      
      private static var _infoMC:HeroInfoMC;
      
      private static var _parentObj:DisplayObjectContainer;
      
      private var _bgSkin:UISkin;
      
      private const FIX:int = 2;
      
      public function HeroInfoMC()
      {
         super();
      }
      
      public static function setBase(param1:DisplayObjectContainer) : void
      {
         _parentObj = param1;
      }
      
      public static function setContent(param1:HeroDetailData) : void
      {
         if(param1 == null)
         {
            return;
         }
         _infoMC = _infoMC || new HeroInfoMC();
         _infoMC.dispose();
         _infoMC.addBg();
         var _loc2_:int = _infoMC.setShowObject(param1);
         _infoMC.updateBG(_infoMC.width + 5,_loc2_);
      }
      
      public static function show(param1:Point, param2:Number) : void
      {
         if(!_infoMC)
         {
            return;
         }
         _infoMC.parent && hide();
         _parentObj.addChild(_infoMC);
         _infoMC.setPoint(param1,param2);
      }
      
      public static function hide() : void
      {
         _infoMC && _infoMC.parent && _infoMC.parent.removeChild(_infoMC);
         _infoMC && _infoMC.dispose();
      }
      
      public function addBg() : void
      {
         this._bgSkin = UIManager.getUISkin("info_bg");
         this._bgSkin.setSize(130,180);
         _infoMC.addChild(this._bgSkin);
      }
      
      public function updateBG(param1:uint, param2:uint) : void
      {
         this._bgSkin.setSize(param1,param2);
      }
      
      public function setPoint(param1:Point, param2:Number) : void
      {
         if(param1.x + _infoMC.width > _parentObj.stage.stageWidth)
         {
            param1.x -= _infoMC.width;
         }
         if(param1.y + _infoMC.height > _parentObj.stage.stageHeight)
         {
            param1.y = param1.y - _infoMC.height + param2;
            if(param1.y < 0)
            {
               param1.y = 10;
            }
         }
         this.x = param1.x;
         this.y = param1.y;
      }
      
      public function setShowObject(param1:HeroDetailData) : Number
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:UISkin = null;
         var _loc2_:HeroSkillInfoADT = new HeroSkillInfoADT();
         _loc2_.htid = param1.htid;
         var _loc3_:int = 6;
         var _loc4_:uint = HeroDataUtil.indexHeroNameColor(param1.htid);
         var _loc5_:String = MessageReceive.parseColor(_loc4_);
         var _loc6_:String = "<font color=\'" + _loc5_ + "\'>";
         _loc6_ = _loc6_ + ("Lv." + param1.level + "  ");
         _loc6_ = _loc6_ + (param1.name + "</font>");
         _loc3_ += this.addItem(_loc6_,5,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         this.addItem(Globalization.getString("heroInfoMC.7") + ":",5,_loc3_,TextFormatLib.format_0xFFF5CE_12px);
         _loc3_ += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.3"),HeroDataUtil.getHeroStarLevel(param1.htid)),65,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         if(param1.isRole)
         {
            _loc7_ = param1.skillInfo.nomalSkill.name;
            _loc8_ = param1.skillInfo.killSkill.name;
         }
         else
         {
            _loc7_ = _loc2_.nomalSkill.name ? _loc2_.nomalSkill.name : Globalization.getString("user.8");
            _loc8_ = _loc2_.killSkill.name ? _loc2_.killSkill.name : Globalization.getString("user.8");
         }
         this.addItem(_loc7_,65,_loc3_,TextFormatLib.format_0xFFF5CE_12px);
         _loc3_ += this.addItem(Globalization.getString("heroInfoMC.1") + ":",5,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         this.addItem(_loc8_,65,_loc3_,TextFormatLib.format_0xFFF5CE_12px);
         _loc3_ += this.addItem(Globalization.getString("heroInfoMC.2") + ":",5,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         if(param1.hid != 0)
         {
            this.addItem(Globalization.getString("heroInfoMC.3") + ":",5,_loc3_,TextFormatLib.format_0xFFF5CE_12px);
            _loc3_ += this.addItem(param1.curHp.toString(),65,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            _loc9_ = UIManager.getUISkin("line2");
            _loc9_.width = 120;
            _loc9_.x = 5;
            _loc9_.y = _loc3_;
            _loc3_ += 6;
            addChild(_loc9_);
            this.addItem(NumberHelper.getNumberString(param1.strength,this.FIX),65,_loc3_,TextFormatLib.format_0xFFF5CE_12px);
            _loc3_ += this.addItem(Globalization.getString("heroInfoMC.4") + ":",5,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            this.addItem(NumberHelper.getNumberString(param1.agile,this.FIX),65,_loc3_,TextFormatLib.format_0xFFF5CE_12px);
            _loc3_ += this.addItem(Globalization.getString("heroInfoMC.5") + ":",5,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            this.addItem(NumberHelper.getNumberString(param1.intelligence,this.FIX),65,_loc3_,TextFormatLib.format_0xFFF5CE_12px);
            _loc3_ += this.addItem(Globalization.getString("heroInfoMC.6") + ":",5,_loc3_,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         }
         return _loc3_ + 5;
      }
      
      private function addItem(param1:String, param2:uint, param3:uint, param4:TextFormat, param5:uint = 0, param6:Boolean = false) : Label
      {
         var _loc7_:Label = new Label("",param4,[],!param6);
         if(param5)
         {
            _loc7_.textColor = param5;
         }
         _loc7_.htmlText = param1;
         _loc7_.wordWrap = param6;
         _loc7_.selectable = false;
         if(param6)
         {
            _loc7_.width = 180;
         }
         addChild(_loc7_);
         _loc7_.x = param2;
         _loc7_.y = param3;
         return _loc7_;
      }
   }
}

