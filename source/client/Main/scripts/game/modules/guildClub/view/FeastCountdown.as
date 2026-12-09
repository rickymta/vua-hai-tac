package game.modules.guildClub.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import util.Globalization;
   
   public class FeastCountdown extends ModulePart
   {
      
      public var lbl1:Label;
      
      public var lblTime:Label;
      
      public var lblGain:Label;
      
      public var lbldesc:Label;
      
      public var timer:CountTimer;
      
      public var lblTitle:Label;
      
      public var experience:Number;
      
      public var time:Number;
      
      public function FeastCountdown()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.setSize(166,95);
         addChild(_loc1_);
         this.lblTitle = new Label(Globalization.getString("Globalization.354"),TextFormatLib.format_0xFFB932_14px);
         addChild(this.lblTitle);
         this.lblTitle.y = 9;
         this.lblTitle.x = this.width - this.lblTitle.width >> 1;
         this.lbl1 = new Label(Globalization.getString("Globalization.355"),TextFormatLib.format_0xFFED89_12px);
         addChild(this.lbl1);
         this.lbl1.y = 40;
         this.lblGain = new Label("",TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblGain);
         this.lblGain.y = this.lbl1.y + 25;
         this.lbldesc = new Label(Globalization.getString("Globalization.356"),TextFormatLib.format_0x00FF00_12px);
         addChild(this.lbldesc);
         this.lbldesc.y = this.lblGain.y + 25;
         this.lblGain.x = this.lbldesc.x = this.lbl1.x = 20;
         this.lblTime = new Label("00:00",TextFormatLib.format_verdana_0x00a8ff_12px);
         addChild(this.lblTime);
         this.lblTime.x = this.lbl1.x + this.lbl1.width + 10;
         this.lblTime.y = this.lbl1.y;
         this.timer = new CountTimer();
         AppFacade.instance.registerMediator(new FeastCountdownMediator(null,this));
         this.isLive = false;
         this.lblTime.x = 99;
         this.lblTime.y = 26;
         this.lblGain.x = 8;
         this.lblGain.y = 47;
         this.lblTitle.x = 42;
         this.lblTitle.y = 5;
         this.lbl1.x = 8;
         this.lbl1.y = 26;
         this.lbldesc.x = 8;
         this.lbldesc.y = 68;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(FeastCountdownMediator.NAME);
         super.dispose();
      }
      
      public function pos() : void
      {
         this.x = Core.stgW - 170 - 10;
         this.y = Core.stgH - this.height - 126;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.pos();
      }
   }
}

