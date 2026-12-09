package union.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.activity.view.win.help.UnionShopHelpWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import union.mediators.UnionShopMediator;
   import union.view.component.MysteryShopComp;
   import union.view.component.UnionShopComp;
   import union.view.component.UnionShopRewardLookWin;
   import util.Globalization;
   
   public class UnionShopView extends UISprite
   {
      
      public var shopLvpb:ProgressBar;
      
      public var shoplabText:Label;
      
      private var shopName:Label;
      
      public var bellyBuildBtn:Button;
      
      public var goldBuildBtn:Button;
      
      public var itemBuildBtn:Button;
      
      private var underBg:UISkin;
      
      private var bellyIcon:UISkin;
      
      private var goldIcon:UISkin;
      
      private var itemIcon:UISkin;
      
      private var nowBuildValue:Label;
      
      public var unionShopBuildValue:int;
      
      private var buildValueLb:Label;
      
      private var unionShopComp:UnionShopComp;
      
      public var mysteryShopComp:MysteryShopComp;
      
      private var tab:TabPane;
      
      private var lowLb:Label;
      
      private var guildLvLb:Label;
      
      private var lookRewardBtn:ImgButton;
      
      private var helpBtn:ImgButton;
      
      private var line:UISkin;
      
      private var line2:UISkin;
      
      private var headIconBg:UISkin;
      
      private var headIcon:UISkin;
      
      public function UnionShopView()
      {
         super();
         this.underBg = UIManager.getUISkin("unionShopComBg");
         this.underBg.x = 15;
         this.underBg.y = -5;
         this.underBg.width = 655;
         this.underBg.height = 420;
         addChild(this.underBg);
         var _loc1_:int = int(XmlManager.unionShopXml.children()[0].attribute("shop_needlevel"));
         var _loc2_:int = int(XmlManager.unionShopXml.children()[0].attribute("shop_guildlevel"));
         this.lowLb = new Label(StringUtil.substitute(Globalization.getString("unionShop.23"),_loc1_),TextFormatLib.format_verdana_0xff0000_12px);
         this.lowLb.x = 250;
         this.lowLb.y = 150;
         addChild(this.lowLb);
         this.guildLvLb = new Label(StringUtil.substitute(Globalization.getString("unionShop.24"),_loc2_),TextFormatLib.format_verdana_0xff0000_12px);
         this.guildLvLb.x = 250;
         this.guildLvLb.y = 200;
         addChild(this.guildLvLb);
         this.bellyBuildBtn = new Button(Globalization.getString("unionShop.25"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.bellyBuildBtn.setTextOffset(0,-1);
         this.bellyBuildBtn.x = 270;
         this.bellyBuildBtn.y = 80;
         this.goldBuildBtn = new Button(Globalization.getString("unionShop.26"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.goldBuildBtn.setTextOffset(0,-1);
         this.goldBuildBtn.x = this.bellyBuildBtn.x + 83;
         this.goldBuildBtn.y = this.bellyBuildBtn.y;
         this.itemBuildBtn = new Button(Globalization.getString("unionShop.27"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.itemBuildBtn.setTextOffset(0,-1);
         this.itemBuildBtn.x = this.goldBuildBtn.x + 83;
         this.itemBuildBtn.y = this.bellyBuildBtn.y;
         AppFacade.instance.registerMediator(new UnionShopMediator(this));
      }
      
      public function initUI() : void
      {
         this.lowLb.visible = false;
         this.guildLvLb.visible = false;
         this.headIconBg = UIManager.getUISkin("unionShopHeadIconBg");
         this.headIconBg.x = this.underBg.x + 13;
         this.headIconBg.y = this.underBg.y + 35;
         this.headIconBg.width = 70;
         this.headIconBg.height = 70;
         addChild(this.headIconBg);
         this.headIcon = UIManager.getUISkin("unionShopIcon");
         this.headIcon.x = this.underBg.x + 13;
         this.headIcon.y = this.underBg.y + 35;
         addChild(this.headIcon);
         this.line = UIManager.getUISkin("split_line");
         this.line.x = this.underBg.x + 5;
         this.line.y = this.underBg.y + 30;
         this.line.width = 635;
         addChild(this.line);
         this.line2 = UIManager.getUISkin("line");
         this.line2.x = this.underBg.x + 5;
         this.line2.y = this.underBg.y + 115;
         this.line2.width = 635;
         addChild(this.line2);
         this.tab = new TabPane([Globalization.getString("unionShop.2"),Globalization.getString("unionShop.1")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = this.underBg.x + 25;
         this.tab.y = this.underBg.y + 150;
         addChild(this.tab);
         var _loc1_:UISkin = UIManager.getUISkin("unionShopCompLittleBg");
         addChild(_loc1_);
         _loc1_.x = this.underBg.x + 15;
         _loc1_.y = this.underBg.y + 150;
         _loc1_.width = 630;
         _loc1_.height = 260;
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         this.shopName = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.shopName.x = this.underBg.x + 90;
         this.shopName.y = this.underBg.y + 37;
         this.addChild(this.shopName);
         this.shopLvpb = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"),150);
         this.shopLvpb.x = this.underBg.x + 88;
         this.shopLvpb.y = this.underBg.y + 65;
         this.shopLvpb.updateProgressByVal(99999,99999);
         this.addChild(this.shopLvpb);
         var _loc2_:UISkin = UIManager.getUISkin("pro_bg_battle");
         _loc2_.x = this.shopLvpb.x - 3;
         _loc2_.y = this.shopLvpb.y - 3;
         _loc2_.width = 156;
         this.addChild(_loc2_);
         this.shoplabText = new Label("",TextFormatLib.format_verdana_0xffffff_9_center,[FilterLib.glow_0x272727_3px],false);
         this.shoplabText.x = _loc2_.x;
         this.shoplabText.y = this.shopLvpb.y - 5;
         this.shoplabText.width = 156;
         this.shoplabText.height = 15;
         this.addChild(this.shoplabText);
         this.nowBuildValue = new Label(Globalization.getString("unionShop.3"),TextFormatLib.format_0xffb932_12px);
         this.nowBuildValue.x = this.underBg.x + 90;
         this.nowBuildValue.y = this.underBg.y + 80;
         addChild(this.nowBuildValue);
         var _loc3_:UISkin = UIManager.getUISkin("unionShopBuildIcon");
         _loc3_.x = this.nowBuildValue.x + 69;
         _loc3_.y = this.nowBuildValue.y + 4;
         addChild(_loc3_);
         this.buildValueLb = new Label("",TextFormatLib.format_0xffed89_12px,null,false);
         this.buildValueLb.x = this.underBg.x + 172;
         this.buildValueLb.y = this.nowBuildValue.y;
         addChild(this.buildValueLb);
         this.bellyIcon = UIManager.getUISkin("unionShopBellyIcon");
         this.bellyIcon.x = this.bellyBuildBtn.x + 15;
         this.bellyIcon.y = this.bellyBuildBtn.y - 48;
         addChild(this.bellyIcon);
         this.goldIcon = UIManager.getUISkin("unionShopGoldIcon");
         this.goldIcon.x = this.goldBuildBtn.x;
         this.goldIcon.y = this.goldBuildBtn.y - 50;
         addChild(this.goldIcon);
         this.itemIcon = UIManager.getUISkin("unionShopItemIcon");
         this.itemIcon.x = this.itemBuildBtn.x + 3;
         this.itemIcon.y = this.itemBuildBtn.y - 48;
         addChild(this.itemIcon);
         this.lookRewardBtn = new ImgButton(UIManager.getMultiUISkin("unionShopItemLookBtn"));
         this.lookRewardBtn.x = this.itemBuildBtn.x + 95;
         this.lookRewardBtn.y = 32;
         addChild(this.lookRewardBtn);
         this.lookRewardBtn.addEventListener(MouseEvent.CLICK,this.lookAwardHandler);
         this.helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this.helpBtn.x = this.lookRewardBtn.x + 60;
         this.helpBtn.y = this.lookRewardBtn.y;
         this.helpBtn.addEventListener(MouseEvent.CLICK,this.helpWinHandler);
         addChild(this.helpBtn);
         addChild(this.bellyBuildBtn);
         addChild(this.goldBuildBtn);
         addChild(this.itemBuildBtn);
         this.unionShopComp = new UnionShopComp();
         addChild(this.unionShopComp);
         this.unionShopComp.x = 25;
         this.unionShopComp.y = 75;
         this.unionShopComp.visible = false;
         this.mysteryShopComp = new MysteryShopComp();
         addChild(this.mysteryShopComp);
         this.mysteryShopComp.x = 25;
         this.mysteryShopComp.y = 75;
      }
      
      private function lookAwardHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(UnionShopRewardLookWin.NAME,new UnionShopRewardLookWin(),true,true);
      }
      
      private function helpWinHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(UnionShopHelpWindow.NAME,new UnionShopHelpWindow(),true,true);
      }
      
      public function refreshUI(param1:Object) : void
      {
         this.buildValueLb.text = param1.buildNum;
         this.unionShopBuildValue = int(param1.buildNum);
         this.buildExpUpdata(param1);
      }
      
      public function buildNumUpdata() : void
      {
         this.buildValueLb.text = this.unionShopBuildValue.toString();
      }
      
      public function buildExpUpdata(param1:Object) : void
      {
         var curMaxExp:Number = NaN;
         var nowExp:Number = NaN;
         var curObj:Object = param1;
         this.shopName.text = StringUtil.substitute(Globalization.getString("unionShop.11"),int(curObj.guildLevel));
         curMaxExp = int(XmlManager.unionShopLevelXml.children().(@ID == String(curObj.guildLevel)).attribute("guild_upgrade"));
         nowExp = int(curObj.guildExp);
         if(curMaxExp == 0)
         {
            this.shoplabText.text = nowExp + "/" + "MAX";
         }
         else
         {
            this.shoplabText.text = nowExp + "/" + curMaxExp;
         }
         this.shopLvpb.updateProgressByVal(nowExp,curMaxExp);
      }
      
      public function setInfo(param1:Array) : void
      {
         this.unionShopComp.removeItem();
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            this.unionShopComp.initCompItem(param1[_loc2_]);
            this.unionShopComp.shopBox.refresh();
            _loc2_++;
         }
      }
      
      public function setMysteryInfo(param1:Array) : void
      {
         this.mysteryShopComp.removeItem();
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            this.mysteryShopComp.initCompItem(param1[_loc2_]);
            this.mysteryShopComp.viewBox.refresh();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         if(this.lookRewardBtn)
         {
            this.lookRewardBtn.removeEventListener(MouseEvent.CLICK,this.lookAwardHandler);
         }
         if(this.helpBtn)
         {
            this.helpBtn.removeEventListener(MouseEvent.CLICK,this.helpWinHandler);
         }
         AppFacade.instance.removeMediator(UnionShopMediator.NAME);
         super.dispose();
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 0)
         {
            this.unionShopComp.visible = false;
            this.mysteryShopComp.visible = true;
         }
         else if(this.tab.selectedIndex == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.TO_GET_UNIONSHOPINFO);
            this.unionShopComp.visible = true;
            this.mysteryShopComp.visible = false;
         }
      }
   }
}

