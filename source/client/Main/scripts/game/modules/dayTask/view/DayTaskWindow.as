package game.modules.dayTask.view
{
   import flash.display.MovieClip;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.dayTask.view.com.DayTaskRewardPane;
   import game.modules.dayTask.view.com.QualityTaskIcon;
   import game.modules.task.view.com.IntegralBar;
   import game.modules.task.view.com.TargetTaskIcon;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.infoMC.MoneyInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.label.MultiLabel;
   import mmo.ui.control.pane.TitlePane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DayTaskWindow extends PopUpWindow
   {
      
      private var lbl1:Label;
      
      private var lbl2:Label;
      
      private var lbl3:Label;
      
      private var lbl4:Label;
      
      private var lbl5:Label;
      
      private var lbl6:Label;
      
      private var lbl7:Label;
      
      private var lbl8:Label;
      
      private var lbl9:Label;
      
      private var lbl10:Label;
      
      public var lbl11:MultiLabel;
      
      private var lbl12:Label;
      
      public var btnupdate:Button;
      
      public var btnupLevel:Button;
      
      public var btnaccept:Button;
      
      public var btnfree:Button;
      
      public var btnfinish:Button;
      
      public var btnNowFinish:Button;
      
      public var guildBtn:TextButton;
      
      public var btngetreward:Button;
      
      public var lbldaycount:Label;
      
      public var lblName:Label;
      
      public var lbldesc:MultiLabel;
      
      public var lblcount:Label;
      
      public var lblexp:MoneyInfo;
      
      public var lblintegral:MoneyInfo;
      
      public var lbl13:Label;
      
      public var lblrefreshCount:Label;
      
      public var targetIcon1:TargetTaskIcon;
      
      public var targetIcon2:TargetTaskIcon;
      
      public var targetIcon3:TargetTaskIcon;
      
      public var taskIconArray:Array;
      
      public var rewardPane:DayTaskRewardPane;
      
      public var pro:IntegralBar;
      
      public var targetbg:MovieClip;
      
      private var bgskin1:TitlePane;
      
      private var bgskin2:TitlePane;
      
      private var bgskin3:TitlePane;
      
      public var upLevelSprite:UISprite;
      
      public var btnHelp:Button;
      
      private var _upLVBTNEffect:MovieClip;
      
      public var refreshItemLb:Label;
      
      public var addExpLb:Label;
      
      public var addExpNameLb:Label;
      
      public var addExpBg:UISkin;
      
      public var curMCLight:MovieClip;
      
      public function DayTaskWindow(param1:int = 100, param2:int = 100, param3:UISkin = null)
      {
         super(573,448,param3);
         this.setTitleImageData(UIManager.getUISkin("title_daytask").bitmapData);
         this.isLive = true;
         this.init();
         AppFacade.instance.registerMediator(new DayTaskMediator(null,this));
      }
      
      private function init() : void
      {
         var _loc5_:QualityTaskIcon = null;
         this.upLevelSprite = new UISprite();
         this.bgskin1 = new TitlePane(Globalization.getString("Gl.61"));
         addChildToPane(this.bgskin1);
         this.bgskin1.setSize(353,170);
         this.bgskin1.x = 5;
         this.bgskin2 = new TitlePane(Globalization.getString("Gl.62"));
         addChildToPane(this.bgskin2);
         this.bgskin2.setSize(353,217);
         this.bgskin2.y = this.bgskin1.height + 5;
         this.bgskin2.x = 5;
         this.bgskin3 = new TitlePane(Globalization.getString("Gl.63"));
         addChildToPane(this.bgskin3);
         this.bgskin3.setSize(196,391);
         this.bgskin3.x = 367;
         this.targetbg = AssetManager.getMc("MC_DAYTASKFINISHIINTEGRAL");
         addChildToPane(this.targetbg);
         this.targetbg.x = 35 + 60;
         this.targetbg.y = 35 + 65 - 4;
         this.targetbg.visible = false;
         var _loc1_:UISkin = UIManager.getUISkin("daytaskreward");
         addChildToPane(_loc1_);
         _loc1_.x = 376;
         _loc1_.y = 24;
         var _loc2_:UISkin = UIManager.getUISkin("text_bg");
         addChildToPane(_loc2_);
         this.lbl2 = new Label(Globalization.getString("Gl.64"),TextFormatLib.format_0xFFB932_12px);
         addToPane(this.lbl2);
         this.lbl2.x = 220;
         this.lbl2.y = 35;
         _loc2_.setSize(180,92);
         _loc2_.y = this.lbl2.y - 5;
         _loc2_.x = 182;
         this.lbl5 = new Label(Globalization.getString("Gl.65"),TextFormatLib.format_0x00FF00_12px);
         addToPane(this.lbl5);
         this.lbl5.x = 190 - 30;
         this.lbl5.y = 203;
         this.lbldaycount = new Label("0/10",TextFormatLib.format_0xFFED89_12px);
         addToPane(this.lbldaycount);
         this.lbldaycount.x = this.lbl5.x + this.lbl5.width + 5;
         this.lbldaycount.y = this.lbl5.y;
         this.lbl6 = new Label(Globalization.getString("Gl.66"),TextFormatLib.format_0xFFB932_12px);
         addToPane(this.lbl6);
         this.lbl6.x = 25;
         this.lbl6.y = 275;
         this.lbl7 = new Label(Globalization.getString("Gl.67"),TextFormatLib.format_0xFFB932_12px);
         addToPane(this.lbl7);
         this.lbl7.y = this.lbl6.y + 23;
         this.lbl7.x = this.lbl6.x;
         this.lbl8 = new Label(Globalization.getString("Gl.68"),TextFormatLib.format_0xFFB932_12px);
         addToPane(this.lbl8);
         this.lbl8.x = this.lbl7.x;
         this.lbl8.y = this.lbl7.y + 40;
         this.lbl9 = new Label(Globalization.getString("Gl.69"),TextFormatLib.format_0xFFB932_12px);
         addToPane(this.lbl9);
         this.lbl9.x = this.lbl8.x;
         this.lbl9.y = this.lbl8.y + 23;
         this.lbl10 = new Label(Globalization.getString("Gl.70"),TextFormatLib.format_0xFFB932_12px);
         addToPane(this.lbl10);
         this.lbl10.x = 417;
         this.lbl10.y = 27;
         this.lbl12 = new Label(Globalization.getString("Gl.69"),TextFormatLib.format_0xFFB932_12px);
         addChildToPane(this.lbl12);
         this.lbl12.y = this.lbl10.y;
         this.lbl12.x = this.lbl10.x + 77;
         this.btnupdate = new Button(Globalization.getString("Gl.71"),null,55,UIManager.getMultiUISkin("btn_topMenu"));
         addChildToPane(this.btnupdate);
         this.btnupdate.setToolTip(Globalization.getString("dayTaskTips.1"));
         this.btnupdate.setTextOffset(0,-2);
         this.btnupdate.x = 295;
         this.btnupdate.y = 233;
         this.refreshItemLb = new Label("",TextFormatLib.format_0xffb932_12px);
         this.refreshItemLb.textColor = 65280;
         addChildToPane(this.refreshItemLb);
         this.refreshItemLb.width = 90;
         this.refreshItemLb.multiline = true;
         this.refreshItemLb.wordWrap = true;
         this.refreshItemLb.autoSize = "center";
         this.refreshItemLb.x = 270;
         this.refreshItemLb.y = 203;
         this.btnupLevel = new Button(Globalization.getString("Gl.72"),null,82);
         addChildToPane(this.btnupLevel);
         this.btnupLevel.x = 380;
         this.btnupLevel.y = 354;
         this.btnaccept = new Button(Globalization.getString("Gl.73"),null,82);
         addChildToPane(this.btnaccept);
         this.btnaccept.x = 262;
         this.btnaccept.y = 354;
         this.btnNowFinish = new Button(Globalization.getString("Gl.74"),null,82);
         addChildToPane(this.btnNowFinish);
         this.btnNowFinish.x = 262;
         this.btnNowFinish.y = 320;
         this.guildBtn = new TextButton("",80,null,null,15531806,15810387,15531806);
         addChildToPane(this.guildBtn);
         this.guildBtn.x = this.btnNowFinish.x - this.guildBtn.width - 10;
         this.guildBtn.y = 326;
         this.btnfinish = new Button(Globalization.getString("Gl.75"),null,82);
         addChildToPane(this.btnfinish);
         this.btnfinish.x = this.btnaccept.x;
         this.btnfinish.y = this.btnaccept.y;
         this.btnfree = new Button(Globalization.getString("Gl.76"),null,82);
         addChildToPane(this.btnfree);
         this.btnfree.x = this.btnaccept.x;
         this.btnfree.y = this.btnaccept.y;
         this.btngetreward = new Button(Globalization.getString("daytaskgetaward.1"),null,82);
         addChildToPane(this.btngetreward);
         this.btngetreward.x = 461;
         this.btngetreward.y = this.btnupLevel.y;
         this.lblName = new Label("",TextFormatLib.format_0xfff5ce_12px);
         addChildToPane(this.lblName);
         this.lblName.y = this.lbl6.y;
         this.lblName.x = this.lbl6.x + 35;
         this.lbldesc = new MultiLabel(254,0,TextFormatLib.format_0xfff5ce_12px);
         addChildToPane(this.lbldesc);
         this.lbldesc.filters = [FilterLib.glow_0x272727];
         this.lbldesc.y = this.lbl7.y;
         this.lbldesc.x = this.lbl7.x + 35;
         this.lblcount = new Label("",TextFormatLib.format_0xfff5ce_12px);
         addChildToPane(this.lblcount);
         this.lblcount.x = this.lbl8.x + 35;
         this.lblcount.y = this.lbl8.y;
         this.lblexp = new MoneyInfo(Globalization.getString("Gl.78"),TextFormatLib.format_0xFFB932_12px,null,"",TextFormatLib.format_0xfff5ce_12px,null,90);
         addChildToPane(this.lblexp);
         this.lblexp.x = this.lblcount.x;
         this.lblexp.y = this.lbl9.y;
         this.lblintegral = new MoneyInfo(Globalization.getString("Gl.79"),TextFormatLib.format_0xFFB932_12px,null,"",TextFormatLib.format_0xfff5ce_12px,null,90);
         addChildToPane(this.lblintegral);
         this.lblintegral.x = this.lblexp.x + 95;
         this.lblintegral.y = this.lblexp.y;
         this.lbl11 = new MultiLabel(165,0,TextFormatLib.format_0xFFED89_12px);
         addChildToPane(this.lbl11);
         this.lbl11.x = this.lbl2.x - 36;
         this.lbl11.y = this.lbl2.y + 22;
         this.lbl11.filters = [FilterLib.glow_0x272727];
         this.lbl11.text = Globalization.getString("Gl.80");
         this.targetIcon1 = new TargetTaskIcon();
         addChildToPane(this.targetIcon1);
         this.targetIcon1.x = 68;
         this.targetIcon1.y = 34 - 4;
         this.targetIcon2 = new TargetTaskIcon();
         addChildToPane(this.targetIcon2);
         this.targetIcon2.x = 21;
         this.targetIcon2.y = 105 - 10 - 4;
         this.targetIcon3 = new TargetTaskIcon();
         addChildToPane(this.targetIcon3);
         this.targetIcon3.x = 117;
         this.targetIcon3.y = 105 - 10 - 4;
         this.addExpBg = UIManager.getUISkin("label_bg_3char");
         this.addExpBg.width = 135;
         addChildToPane(this.addExpBg);
         this.addExpNameLb = new Label(Globalization.getString("daytaskRole.1"),TextFormatLib.format_0xffed89_12px);
         addChildToPane(this.addExpNameLb);
         this.addExpBg.x = 25;
         this.addExpNameLb.x = 27;
         this.addExpNameLb.y = this.targetIcon2.y + 52;
         --this.addExpNameLb.y;
         this.addExpLb = new Label("",TextFormatLib.format_0xFF6600_12px);
         addChildToPane(this.addExpLb);
         this.addExpLb.x = this.addExpNameLb.x + 60;
         this.addExpLb.y = this.addExpNameLb.y;
         this.taskIconArray = [];
         var _loc3_:int = 0;
         while(_loc3_ < 5)
         {
            _loc5_ = new QualityTaskIcon();
            addChildToPane(_loc5_);
            this.taskIconArray.push(_loc5_);
            _loc5_.x = _loc3_ * 56 + 14;
            _loc5_.y = 225;
            _loc3_++;
         }
         this.rewardPane = new DayTaskRewardPane();
         addChildToPane(this.rewardPane);
         this.rewardPane.y = 50;
         this.rewardPane.x = 422;
         this.pro = new IntegralBar();
         addChildToPane(this.pro);
         this.pro.x = 380;
         this.pro.y = 331;
         var _loc4_:UISkin = UIManager.getUISkin("daytasksplit");
         addChildToPane(_loc4_);
         _loc4_.y = _loc1_.y;
         _loc4_.x = _loc1_.x + 72;
         this.btnHelp = new Button(Globalization.getString("Gl.81"),null,72);
         addChildToPane(this.btnHelp);
         this.lbl13 = new Label(Globalization.getString("Gl.169"),TextFormatLib.format_0x00FF00_12px);
         addChildToPane(this.lbl13);
         this.lblrefreshCount = new Label("0",TextFormatLib.format_0xFFED89_12px);
         addChildToPane(this.lblrefreshCount);
         this.btnfinish.x = 262;
         this.btnfinish.y = 354;
         this.btnfree.x = 262;
         this.btnfree.y = 354;
         this.lbldaycount.x = 259;
         this.lbldaycount.y = 203;
         this.targetIcon1.x = 68;
         this.targetIcon1.y = 34 - 4;
         this.pro.x = 380;
         this.pro.y = 41;
         this.btnupLevel.x = 380;
         this.btnupLevel.y = 354;
         this.targetIcon2.x = 21;
         this.targetIcon2.y = 105 - 10 - 4;
         this.btnHelp.x = 227;
         this.btnHelp.y = 124;
         this.btnaccept.x = 262;
         this.btnaccept.y = 354;
         this.targetIcon3.x = 117;
         this.targetIcon3.y = 105 - 10 - 4;
         this.lblexp.x = 60;
         this.lblexp.y = 361;
         this.btngetreward.x = 461;
         this.btngetreward.y = 354;
         this.lbldesc.x = 60;
         this.lbldesc.y = 298;
         this.lblintegral.x = 155;
         this.lblintegral.y = 361;
         this.lblName.x = 60;
         this.lblName.y = 275;
         this.rewardPane.x = 422;
         this.rewardPane.y = 50;
         this.lblcount.x = 60;
         this.lblcount.y = 338;
         this.btnupdate.x = 295;
         this.btnupdate.y = 233;
         this.lbl5.x = 51 - 30;
         this.lbldaycount.x = 117 - 30;
         this.lblrefreshCount.y = this.lbl13.y = this.lbl5.y;
         this.lbl13.x = 173 - 28;
         this.lblrefreshCount.x = 280 - 35;
         addChildToPane(this.upLevelSprite);
         this.upLevelSprite.addChild(this.btnupLevel);
         this.upLevelSprite.x = this.btnupLevel.x;
         this.upLevelSprite.y = this.btnupLevel.y;
         this.btnupLevel.x = 0;
         this.btnupLevel.y = 0;
      }
      
      public function changeAddExpLb(param1:int) : void
      {
         this.removeLightShy();
         this.addExpLb.text = "" + param1;
         if(MainData.getInstance().dayTaskData.levelid >= 6)
         {
            this.addExpLb.visible = true;
            this.addExpNameLb.visible = true;
            this.addExpBg.visible = true;
         }
         else
         {
            this.addExpLb.visible = false;
            this.addExpNameLb.visible = false;
            this.addExpBg.visible = false;
         }
      }
      
      private function removeLightShy() : void
      {
         if(Boolean(this.curMCLight) && Boolean(this.curMCLight.parent))
         {
            this.curMCLight.gotoAndStop(1);
            this.curMCLight.parent.removeChild(this.curMCLight);
         }
      }
      
      public function addLightShy() : void
      {
         this.curMCLight = new MovieClip();
         this.curMCLight = AssetManager.getMc("dayTask.UpLVBTNEffect");
         this.curMCLight.width = 145;
         this.curMCLight.height = 27;
         this.curMCLight.x = this.addExpBg.x - 7;
         this.curMCLight.y = this.addExpBg.y + 34;
         addChild(this.curMCLight);
         this.curMCLight.gotoAndPlay(1);
      }
      
      public function updateNum() : void
      {
         var num:int = 0;
         var itemName:String = null;
         num = MainData.getInstance().bagData.getNumItemByItemTemplate(120036);
         itemName = XmlManager.itemsConf.children().item.(@id == 120036).attribute("name");
         this.refreshItemLb.text = StringUtil.substitute(Globalization.getString("dayTaskItemRefresh.1"),itemName,num);
      }
      
      public function setUpLVBTNEffect(param1:Boolean = true) : void
      {
         if(param1)
         {
            if(this._upLVBTNEffect == null)
            {
               this._upLVBTNEffect = AssetManager.getMc("dayTask.UpLVBTNEffect");
               this._upLVBTNEffect.mouseChildren = false;
               this._upLVBTNEffect.mouseEnabled = false;
            }
            this._upLVBTNEffect.gotoAndPlay(1);
            this.btnupLevel.parent.addChild(this._upLVBTNEffect);
            this._upLVBTNEffect.x = this.btnupLevel.x - 3;
            --this.btnupLevel.y;
         }
         else if(Boolean(this._upLVBTNEffect) && Boolean(this._upLVBTNEffect.parent))
         {
            this._upLVBTNEffect.gotoAndStop(1);
            this._upLVBTNEffect.parent.removeChild(this._upLVBTNEffect);
         }
      }
      
      override public function get posHeight() : Number
      {
         return 449;
      }
      
      override public function show(param1:Object) : void
      {
      }
      
      override public function close() : void
      {
         if(Boolean(this._upLVBTNEffect) && Boolean(this._upLVBTNEffect.parent))
         {
            this._upLVBTNEffect.gotoAndStop(1);
            this._upLVBTNEffect.parent.removeChild(this._upLVBTNEffect);
         }
         this._upLVBTNEffect = null;
         IconInfoMC.hide();
         super.close();
      }
   }
}

