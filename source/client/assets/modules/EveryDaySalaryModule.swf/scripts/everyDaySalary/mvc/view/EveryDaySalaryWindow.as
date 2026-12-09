package everyDaySalary.mvc.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class EveryDaySalaryWindow extends PopUpWindow
   {
      
      public var _tfVipAward:Label;
      
      public var _vip_txt:Label;
      
      public var _iconVip:UISkin;
      
      public var _tfVipCondition:Label;
      
      public var _tfVipPlan:Label;
      
      public var _rechargeProgress:ProgressBar;
      
      public var _tfWantedLv:Label;
      
      public var _tfWantedLvCondition:Label;
      
      public var _tfWantedAward:Label;
      
      public var _tfWantedNextAward:Label;
      
      public var _tfPrestigeLv:Label;
      
      public var _tfPrestigeLvCondition:Label;
      
      public var _tfPrestigeAward:Label;
      
      public var _tfPrestigeNextAward:Label;
      
      public var _progressLabel:Label;
      
      private var _rechargeContainer:Sprite;
      
      public var vipButton:Button;
      
      public var prestigeButton:Button;
      
      public var wantedButton:Button;
      
      public var allButton:Button;
      
      public var vipPayBtn:Button;
      
      public var prestige:UISkin;
      
      public var star:UISkin;
      
      public function EveryDaySalaryWindow()
      {
         super(515,350);
         AppFacade.instance.registerMediator(new EveryDaySalaryMediator(this));
         this.initDis();
      }
      
      private function initDis() : void
      {
         var bg:UISkin;
         var bg1:UISkin;
         var bg2:UISkin;
         var bg3:UISkin;
         var vipBtn:Button;
         var icon1:Button;
         var rechargeProBg:UISkin;
         var label:Label = null;
         setTitleImageData(UIManager.getUISkin("img_title").bitmapData);
         bg = UIManager.getUISkin("group_bg");
         bg.setSize(490,300);
         this.addChild(bg);
         bg.x = this.width - bg.width >> 1;
         bg.y = this.height - bg.height - 15;
         bg1 = UIManager.getUISkin("black_bg2");
         bg1.setSize(460,80);
         bg2 = UIManager.getUISkin("black_bg2");
         bg2.setSize(460,80);
         bg3 = UIManager.getUISkin("black_bg2");
         bg3.setSize(460,80);
         this.addChild(bg1);
         this.addChild(bg2);
         this.addChild(bg3);
         bg1.x = bg2.x = bg3.x = this.width - bg1.width >> 1;
         bg1.y = 130 - 85;
         bg2.y = 218 - 85;
         bg3.y = 306 - 85;
         this.vipPayBtn = new Button(Globalization.getString("everydaySalary.13"),null,80);
         this.vipButton = new Button(Globalization.getString("everydaySalary.1"),null,80);
         this.wantedButton = new Button(Globalization.getString("everydaySalary.1"),null,80);
         this.prestigeButton = new Button(Globalization.getString("everydaySalary.1"),null,80);
         this.allButton = new Button(Globalization.getString("everydaySalary.2"));
         this.addChild(this.vipPayBtn);
         this.addChild(this.vipButton);
         this.addChild(this.wantedButton);
         this.addChild(this.prestigeButton);
         this.addChild(this.allButton);
         this.vipPayBtn.x = this.vipButton.x = this.wantedButton.x = this.prestigeButton.x = 390;
         this.vipPayBtn.y = this.vipButton.y = 175 - 85;
         this.wantedButton.y = 263 - 85;
         this.prestigeButton.y = 351 - 85;
         this.allButton.x = 370;
         this.allButton.y = 385 - 85;
         vipBtn = new Button(Globalization.getString("ui.23"),TextFormatLib.format_0xFFB932_12px,90,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.addChild(vipBtn);
         vipBtn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            AppFacade.instance.sendNotification(NoticeConst.ONLINE_GIVE_GOLD);
         });
         vipBtn.x = 102;
         vipBtn.y = 177 - 85;
         icon1 = new Button(null,null,120,UIManager.getMultiUISkin("vip_salary"));
         this.addChild(icon1);
         icon1.x = 35;
         icon1.y = 135 - 85;
         icon1.mouseEnabled = false;
         this._iconVip = UIManager.getUISkin("VIP");
         this._iconVip.x = 105;
         this._iconVip.y = 135 - 85;
         this.addChild(this._iconVip);
         this._rechargeContainer = new Sprite();
         this.addChild(this._rechargeContainer);
         rechargeProBg = UIManager.getUISkin("pro_gray2");
         rechargeProBg.setSize(300,20);
         this._rechargeContainer.addChild(rechargeProBg);
         this._rechargeProgress = new ProgressBar(UIManager.getUISkin("pro_yellow"),null,290);
         this._rechargeProgress.updateProgressByVal(0,0);
         this._rechargeProgress.x = 5;
         this._rechargeProgress.y = 5;
         this._rechargeContainer.addChild(this._rechargeProgress);
         this._progressLabel = new Label("888888887/888888888",TextFormatLib.format_0xFFFFFF_9px);
         this._progressLabel.x = 0;
         this._progressLabel.y = rechargeProBg.y + 2;
         this._progressLabel.width = 300;
         this._progressLabel.autoSize = TextFieldAutoSize.CENTER;
         this._rechargeContainer.addChild(this._progressLabel);
         this._rechargeContainer.x = 100;
         this._rechargeContainer.y = 155 - 85;
         this._vip_txt = new Label("",TextFormatLib.format_0xFFFCB3_9px,[FilterLib.glow_0xFFBA00_5px]);
         this._vip_txt.height = 11;
         this._vip_txt.x = this._iconVip.x + 29;
         this._vip_txt.y = this._iconVip.y + 2;
         this.addChild(this._vip_txt);
         this._tfVipCondition = new Label(StringUtil.substitute(Globalization.getString("everydaySalary.3"),2,1760000),TextFormatLib.format_0xffed89_12px);
         this._tfVipCondition.x = this._iconVip.x + this._iconVip.width + 3;
         this._tfVipCondition.y = 135 - 85;
         this.addChild(this._tfVipCondition);
         label = new Label(Globalization.getString("everydaySalary.4"),TextFormatLib.format_0xffed89_12px);
         label.x = 245;
         label.y = 355 - 88 - 88 - 85;
         this.addChild(label);
         this._tfVipAward = new Label("",TextFormatLib.format_0xffed89_12px);
         this._tfVipAward.x = label.x + label.textWidth;
         this._tfVipAward.y = label.y;
         this.addChild(this._tfVipAward);
         this.star = UIManager.getUISkin("star");
         this.star.x = 185;
         this.star.y = 230 - 85;
         this.addChild(this.star);
         icon1 = new Button(null,null,120,UIManager.getMultiUISkin("wantedSalary"));
         this.addChild(icon1);
         icon1.x = 35;
         icon1.y = 135 + 88 - 85;
         icon1.mouseEnabled = false;
         label = new Label(Globalization.getString("everydaySalary.5"),TextFormatLib.format_0xffed89_12px);
         label.x = 100;
         label.y = 320 - 88 - 85;
         this.addChild(label);
         this._tfWantedLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._tfWantedLv.x = label.x + label.textWidth;
         this._tfWantedLv.y = label.y;
         this.addChild(this._tfWantedLv);
         label = new Label(Globalization.getString("everydaySalary.6"),TextFormatLib.format_0xffed89_12px);
         label.x = 245;
         label.y = 320 - 88 - 85;
         this.addChild(label);
         this._tfWantedLvCondition = new Label("",TextFormatLib.format_0xffed89_12px);
         this._tfWantedLvCondition.x = label.x + label.textWidth;
         this._tfWantedLvCondition.y = label.y;
         this.addChild(this._tfWantedLvCondition);
         label = new Label(Globalization.getString("everydaySalary.4"),TextFormatLib.format_0xffed89_12px);
         label.x = 100;
         label.y = 355 - 88 - 85;
         this.addChild(label);
         this._tfWantedAward = new Label("",TextFormatLib.format_0xffed89_12px);
         this._tfWantedAward.x = label.x + label.textWidth;
         this._tfWantedAward.y = label.y;
         this.addChild(this._tfWantedAward);
         label = new Label(Globalization.getString("everydaySalary.7"),TextFormatLib.format_0xffed89_12px);
         label.x = 245;
         label.y = 355 - 88 - 85;
         this.addChild(label);
         this._tfWantedNextAward = new Label("",TextFormatLib.format_0xffed89_12px);
         this._tfWantedNextAward.x = label.x + label.textWidth;
         this._tfWantedNextAward.y = label.y;
         this.addChild(this._tfWantedNextAward);
         this.prestige = UIManager.getUISkin("prestige");
         this.prestige.x = 185;
         this.prestige.y = 322 - 85;
         this.addChild(this.prestige);
         icon1 = new Button(null,null,120,UIManager.getMultiUISkin("prestigeSalary"));
         this.addChild(icon1);
         icon1.x = 35;
         icon1.y = 135 + 88 + 88 - 85;
         icon1.mouseEnabled = false;
         label = new Label(Globalization.getString("everydaySalary.8"),TextFormatLib.format_0xffed89_12px);
         label.x = 100;
         label.y = 320 - 85;
         this.addChild(label);
         this._tfPrestigeLv = new Label("888",TextFormatLib.format_0x00FF00_12px);
         this._tfPrestigeLv.x = label.x + label.textWidth;
         this._tfPrestigeLv.y = label.y;
         this.addChild(this._tfPrestigeLv);
         label = new Label(Globalization.getString("everydaySalary.6"),TextFormatLib.format_0xffed89_12px);
         label.x = 245;
         label.y = 320 - 85;
         this.addChild(label);
         this._tfPrestigeLvCondition = new Label("",TextFormatLib.format_0xffed89_12px);
         this._tfPrestigeLvCondition.x = label.x + label.textWidth;
         this._tfPrestigeLvCondition.y = label.y;
         this.addChild(this._tfPrestigeLvCondition);
         label = new Label(Globalization.getString("everydaySalary.4"),TextFormatLib.format_0xffed89_12px);
         label.x = 100;
         label.y = 355 - 85;
         this.addChild(label);
         this._tfPrestigeAward = new Label("",TextFormatLib.format_0xffed89_12px);
         this._tfPrestigeAward.x = label.x + label.textWidth;
         this._tfPrestigeAward.y = label.y;
         this.addChild(this._tfPrestigeAward);
         label = new Label(Globalization.getString("everydaySalary.7"),TextFormatLib.format_0xffed89_12px);
         label.x = 245;
         label.y = 355 - 85;
         this.addChild(label);
         this._tfPrestigeNextAward = new Label("",TextFormatLib.format_0xffed89_12px);
         this._tfPrestigeNextAward.x = label.x + label.textWidth;
         this._tfPrestigeNextAward.y = label.y;
         this.addChild(this._tfPrestigeNextAward);
         label = new Label(Globalization.getString("everydaySalary.12"),TextFormatLib.gold_12px);
         label.x = 120;
         label.y = 305;
         this.addChild(label);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.sendNotification(NoticeConst.SC_GIFT_GETVIPSALARY);
         AppFacade.instance.removeMediator(EveryDaySalaryMediator.NAME);
      }
   }
}

