package game.modules.guildClub.view
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.label.MultiLabel;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ConfigFeastWindow extends PopUpWindow
   {
      
      public var lbl1:Label;
      
      public var lbl2:Label;
      
      public var lbl3:Label;
      
      public var lbl4:Label;
      
      public var lbl5:Label;
      
      public var lbl6:Label;
      
      public var lbl7:Label;
      
      public var btnOk:Button;
      
      public var btnNo:Button;
      
      public var btnTime:Button;
      
      public var btnClose:Button;
      
      public var lblLevel:Label;
      
      public var lblTimes:Label;
      
      public var lblUseIntegral:Label;
      
      public var lblGuildIntegral:Label;
      
      public var lbldesc:MultiLabel;
      
      public var selectTime:Number;
      
      public var lblAward:Label;
      
      public var bg1:UISkin;
      
      public var bg2:UISkin;
      
      public var bg3:UISkin;
      
      public var lblstate:Label;
      
      public var lbl8:Label;
      
      public var lbl8Value:Label;
      
      public var bossBox:CheckBox;
      
      public var selectTips:UISprite;
      
      public function ConfigFeastWindow()
      {
         super(355,382);
         title = Globalization.getString("Globalization.338");
         this.bg1 = UIManager.getUISkin("text_bg");
         addToPane(this.bg1);
         this.bg1.setSize(335,32);
         this.bg2 = UIManager.getUISkin("text_bg");
         addToPane(this.bg2);
         this.bg2.setSize(335,67);
         this.bg3 = UIManager.getUISkin("group_bg");
         addToPane(this.bg3);
         this.bg3.setSize(335,144);
         this.lblstate = new Label(Globalization.getString("Gl.2"),TextFormatLib.format_0xFF0000_14px);
         addToPane(this.lblstate);
         this.lbl1 = new Label(Globalization.getString("Globalization.339"),TextFormatLib.format_0xFFB932_14px);
         addToPane(this.lbl1);
         this.lbl2 = new Label(Globalization.getString("Globalization.340"),TextFormatLib.format_0x00FF00_12px);
         addToPane(this.lbl2);
         this.lbl3 = new Label(Globalization.getString("Globalization.341"),TextFormatLib.format_0xffb932_12px);
         addToPane(this.lbl3);
         this.lblAward = new Label(Globalization.getString("Gl.3"),TextFormatLib.format_0x00a8ff_12px);
         addToPane(this.lblAward);
         this.lbl6 = new Label(Globalization.getString("Globalization.342"),TextFormatLib.format_0x00a8ff_12px);
         addToPane(this.lbl6);
         this.lbldesc = new MultiLabel(316,0,TextFormatLib.format_0xffb932_12px);
         addToPane(this.lbldesc);
         this.lbldesc.filters = [FilterLib.glow_0x272727];
         var _loc1_:XML = XmlManager.getXml("guildboss").children()[0];
         var _loc2_:String = StringUtil.substitute(Globalization.getString("Globalization.343"),_loc1_.@needLevel,_loc1_.@joinTime,_loc1_.@activityNum);
         this.lbldesc.text = _loc2_;
         this.btnOk = new Button(Globalization.queding,null,75);
         addToPane(this.btnOk);
         this.btnNo = new Button(Globalization.quxiao,null,75);
         addToPane(this.btnNo);
         this.btnTime = new Button(Globalization.getString("Globalization.344"),null,81,UIManager.getMultiUISkin("btn_topMenu"));
         addToPane(this.btnTime);
         this.btnTime.setTextOffset(0,-2);
         this.btnClose = new Button(Globalization.guanbi,null,75);
         addToPane(this.btnClose);
         this.lblLevel = new Label("Lv.999",TextFormatLib.format_Verdana_0x00FF00_12px);
         addToPane(this.lblLevel);
         this.lblTimes = new Label("00:00:00",TextFormatLib.format_verdana_0xffed89_12px);
         addToPane(this.lblTimes);
         this.lblUseIntegral = new Label("",TextFormatLib.white_12px);
         addToPane(this.lblUseIntegral);
         this.lblGuildIntegral = new Label("",TextFormatLib.white_12px);
         addToPane(this.lblGuildIntegral);
         this.lbl8 = new Label(Globalization.getString("Globalization.404"),TextFormatLib.format_0xFFF600_12px);
         addToPane(this.lbl8);
         this.lbl8Value = new Label("00:00:00",TextFormatLib.format_verdana_0xffed89_12px);
         addToPane(this.lbl8Value);
         this.bossBox = new CheckBox(Globalization.getString("Globalization.405"),TextFormatLib.format_verdana_0xff0000_12px);
         addToPane(this.bossBox);
         this.selectTips = new UISprite();
         this.selectTips.graphics.beginFill(16711680,0);
         this.selectTips.graphics.drawRect(218,92,106,16);
         addToPane(this.selectTips);
         AppFacade.instance.registerMediator(new ConfigFeastWindowMediator(ConfigFeastWindowMediator.NAME,this));
         this.isLive = false;
         this.lblstate.x = 113;
         this.lblstate.y = 31;
         this.lbldesc.x = 19;
         this.lbldesc.y = 170;
         this.btnTime.x = 233;
         this.btnTime.y = 58;
         this.lbl1.x = 82;
         this.lbl1.y = 2;
         this.bg1.x = 6;
         this.bg1.y = -4;
         this.btnClose.x = 137;
         this.btnClose.y = 297;
         this.lbl2.x = 50;
         this.lbl2.y = 59;
         this.bg2.x = 6;
         this.bg2.y = 52;
         this.lblGuildIntegral.x = 0;
         this.lblGuildIntegral.y = 0;
         this.bg3.x = 6;
         this.bg3.y = 144;
         this.btnOk.x = 92;
         this.btnOk.y = 297;
         this.lblTimes.x = 143;
         this.lblTimes.y = 59;
         this.lblAward.x = 147;
         this.lblAward.y = 122;
         this.lblLevel.x = 206;
         this.lblLevel.y = 2;
         this.lbl3.x = 54;
         this.lbl3.y = 122;
         this.lbl6.x = 18;
         this.lbl6.y = 151;
         this.btnNo.x = 188;
         this.btnNo.y = 297;
         this.lblUseIntegral.x = 0;
         this.lblUseIntegral.y = 0;
         this.lbl8.x = 50;
         this.lbl8.y = 88;
         this.lbl8Value.x = 143;
         this.lbl8Value.y = 88;
         this.bossBox.x = 236;
         this.bossBox.y = 92;
      }
      
      override public function show(param1:Object) : void
      {
      }
      
      public function setTime(param1:Number) : void
      {
         this.selectTime = param1;
         if(this.selectTime == 0)
         {
            this.lblTimes.text = "";
            return;
         }
         var _loc2_:TimeButton = new TimeButton();
         _loc2_.setTime(this.selectTime);
         this.lblTimes.text = _loc2_.lbl.text;
      }
      
      public function setGuildDefendTime(param1:Number) : void
      {
         if(param1 == 0)
         {
            this.lbl8Value.text = "";
            return;
         }
         var _loc2_:TimeButton = new TimeButton();
         _loc2_.setTime(param1);
         this.lbl8Value.text = _loc2_.lbl.text;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ConfigFeastWindowMediator.NAME);
         super.dispose();
      }
   }
}

