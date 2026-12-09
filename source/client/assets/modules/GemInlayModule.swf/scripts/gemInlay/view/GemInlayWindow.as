package gemInlay.view
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelBlockBackSkin;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import gemInlay.event.BuyExpEvent;
   import gemInlay.mediator.GemInlayMediator;
   import gemInlay.proxy.GemInlayProxy;
   import gemInlay.view.mc.BagEquipList;
   import gemInlay.view.mc.EquipedList;
   import gemInlay.view.mc.GemBagPanel;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GemInlayWindow extends PopUpWindow
   {
      
      public var heropanel:HeroPanel;
      
      private var equip:EquipedList;
      
      private var gemBag:GemBagPanel;
      
      private var selectIndex:int;
      
      public var btn_bag:TabButton;
      
      private var bagEquList:BagEquipList;
      
      private var _equipmentListBg:HeroInfoPanelBlockBackSkin;
      
      private var _expImg:UISkin;
      
      private var _expLabel:Label;
      
      private var _pourExpWin:PourExpWindow;
      
      public var buyExpWin:BuyGemExpWindow;
      
      public var tansuoBtn:Button;
      
      public var buyBtn:Button;
      
      public var gemIntegralBtn:Button;
      
      public function GemInlayWindow()
      {
         super(665,525);
         this.isLive = false;
         this.allowDrag = true;
         pane.x += 14;
         pane.y -= 12;
         this.setTitleImageData(UIManager.getUISkin("title_gemInlay").bitmapData);
         this._pourExpWin = new PourExpWindow();
         this._pourExpWin.addEventListener(PourExpWindow.BUY_GEM_EXP,this.onPopUpBuyWin);
         this._equipmentListBg = new HeroInfoPanelBlockBackSkin();
         this._equipmentListBg.x = 118;
         this._equipmentListBg.y = 10;
         this._equipmentListBg.width = 515;
         this._equipmentListBg.height = 230;
         this._equipmentListBg.tileString = Globalization.baoshizhuangbeilan;
         pane.addChild(this._equipmentListBg);
         var _loc1_:HeroInfoPanelBlockBackSkin = new HeroInfoPanelBlockBackSkin();
         _loc1_.x = 119;
         _loc1_.y = 245;
         _loc1_.width = 515;
         _loc1_.height = 237;
         _loc1_.tileString = Globalization.baoshibeibao;
         pane.addChild(_loc1_);
         this.heropanel = new HeroPanel();
         this.heropanel.addEventListener(DataEvent.DATA,this.onSelectChange);
         this.heropanel.x = -6;
         this.heropanel.y = 10;
         pane.addChild(this.heropanel);
         this.equip = new EquipedList();
         this.equip.x = 145;
         this.equip.y = 40;
         pane.addChild(this.equip);
         this.btn_bag = new TabButton("",UIManager.getMultiUISkin("forge_bag"));
         this.btn_bag.x = 56;
         this.btn_bag.y = 366;
         this.heropanel.addChild(this.btn_bag);
         this.btn_bag.addEventListener(MouseEvent.CLICK,this.openBagHandler);
         this.bagEquList = new BagEquipList();
         this.bagEquList.x = 145;
         this.bagEquList.y = 40;
         this.bagEquList.visible = false;
         pane.addChild(this.bagEquList);
         this.gemBag = new GemBagPanel(this.equip,this.bagEquList);
         this.gemBag.x = 110;
         this.gemBag.y = 275;
         pane.addChild(this.gemBag);
         var _loc2_:Label = new Label(Globalization.ronghetips,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 410;
         _loc2_.y = 458;
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("gem.19"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 145;
         _loc3_.y = 213;
         pane.addChild(_loc3_);
         this.equip.show(this.gemBag,this._pourExpWin);
         this.bagEquList.show(this.gemBag,this._pourExpWin);
         this.tansuoBtn = new Button(Globalization.getString("gem.7"),null,65,UIManager.getMultiUISkin("button3"));
         this.tansuoBtn.x = 336;
         this.tansuoBtn.y = 190;
         this.tansuoBtn.setTextOffset(0,-3);
         this.tansuoBtn.addEventListener(MouseEvent.CLICK,this.onTansuoBtnClickHandler);
         this.tansuoBtn.visible = true;
         pane.addChild(this.tansuoBtn);
         this.buyBtn = new Button(Globalization.getString("gem.26"),null,65,UIManager.getMultiUISkin("button3"));
         this.buyBtn.x = 251;
         this.buyBtn.y = 190;
         this.buyBtn.setTextOffset(0,-3);
         this.buyBtn.addEventListener(MouseEvent.CLICK,this.onBuyBtnClickHandler);
         this.buyBtn.setToolTip(Globalization.getString("gem.9"));
         this.buyBtn.visible = true;
         pane.addChild(this.buyBtn);
         this.gemIntegralBtn = new Button(Globalization.getString("gem.29"),null,65,UIManager.getMultiUISkin("button3"));
         this.gemIntegralBtn.x = 165;
         this.gemIntegralBtn.y = 190;
         this.gemIntegralBtn.setTextOffset(0,-3);
         this.gemIntegralBtn.addEventListener(MouseEvent.CLICK,this.onIntegralBtnClickHandler);
         pane.addChild(this.gemIntegralBtn);
         this.gemIntegralBtn.visible = false;
         this.heropanel.setData(MainData.getInstance().groupData.list);
         if(AppFacade.instance.hasMediator(GemInlayMediator.NAME))
         {
            AppFacade.instance.removeMediator(GemInlayMediator.NAME);
            AppFacade.instance.registerMediator(new GemInlayMediator(this));
         }
         else
         {
            AppFacade.instance.registerMediator(new GemInlayMediator(this));
         }
      }
      
      private function onPopUpBuyWin(param1:Event) : void
      {
         this.onBuyBtnClickHandler(null);
      }
      
      private function onTansuoBtnClickHandler(param1:MouseEvent) : void
      {
         if(GameScene.getCurrentScene() == GameScene.BLOODY_WAR)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gem.34"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step24))
         {
            GameScene.enterScene(GameScene.MODULE_EXPLORE,1004);
         }
         else
         {
            PopUpCenter.alertWin(Globalization.getString("npc.3"),null,null,true);
         }
      }
      
      private function onBuyBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         for each(_loc3_ in XmlManager.gemExp.children())
         {
            _loc4_ = int(_loc3_.@openVipGrade3);
            _loc5_ = int(MainData.getInstance().userData.vip);
            if(_loc5_ >= _loc4_)
            {
               _loc2_++;
            }
         }
         this.buyExpWin = new BuyGemExpWindow(_loc2_);
         PopUpCenter.addPopUp(BuyGemExpWindow.NAME,this.buyExpWin,true,true);
         this.buyExpWin.addEventListener(BuyExpEvent.BUY_GEM_EXP,this.onBuyExpHandler);
      }
      
      private function onBuyExpHandler(param1:BuyExpEvent) : void
      {
         this.dispatchEvent(param1);
      }
      
      private function onIntegralBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.MODULE_GEM_INTEGRAL,ModuleParams.act_Open);
         _loc2_.data = true;
         _loc2_.isModel = true;
         _loc2_.isCenter = true;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function openBagHandler(param1:MouseEvent) : void
      {
         this.btn_bag.isCheck = true;
         this.btn_bag.buttonMode = false;
         this.bagEquList.visible = true;
         this.equip.visible = false;
         this._equipmentListBg.tileString = Globalization.getString("gem.5");
         this.heropanel.clearSelectHero();
         this.tansuoBtn.visible = false;
         this.buyBtn.visible = false;
         if(!AppFacade.instance.hasProxy(GemInlayProxy.NAME))
         {
            AppFacade.instance.registerProxy(new GemInlayProxy());
         }
         var _loc2_:GemInlayProxy = AppFacade.instance.retrieveProxy(GemInlayProxy.NAME) as GemInlayProxy;
         _loc2_.herotid = 0;
      }
      
      protected function onSelectChange(param1:DataEvent) : void
      {
         this.tansuoBtn.visible = true;
         this.buyBtn.visible = true;
         this.btn_bag.isCheck = false;
         this.btn_bag.buttonMode = true;
         this.bagEquList.visible = false;
         this.equip.visible = true;
         this._equipmentListBg.tileString = Globalization.baoshizhuangbeilan;
         param1.stopImmediatePropagation();
         this.selectIndex = int(param1.data);
         this.equip.selectHero = int(param1.data);
         this.equip.heroData = MainData.getInstance().groupData.getHeroDataByHeroID(int(param1.data));
         if(!AppFacade.instance.hasProxy(GemInlayProxy.NAME))
         {
            AppFacade.instance.registerProxy(new GemInlayProxy());
         }
         var _loc2_:GemInlayProxy = AppFacade.instance.retrieveProxy(GemInlayProxy.NAME) as GemInlayProxy;
         _loc2_.herotid = this.selectIndex;
      }
      
      public function playGemMovie(param1:Array = null) : void
      {
         this.gemBag.playGemMovie(param1);
      }
      
      public function updateBag() : void
      {
         this.equip.heroData = MainData.getInstance().groupData.getHeroDataByHeroID(this.selectIndex);
         this.equip.updateUI();
         this.gemBag.updataSlot();
         this.bagEquList.updateData();
      }
      
      public function setData() : void
      {
         this.equip.heroData = MainData.getInstance().groupData.getHeroDataByHeroID(this.selectIndex);
         this.equip.updateUI();
         this.gemBag.updataSlot();
         this.bagEquList.updateData();
      }
      
      public function updatePour(param1:int, param2:Boolean) : void
      {
         this._expLabel.text = String(param1);
         if(!param2)
         {
            return;
         }
         this._pourExpWin.setPourGemInfo(this._pourExpWin.gemItemId);
         this._pourExpWin.playEffect();
         this._pourExpWin.expBallToGem();
      }
      
      public function setPourBtn(param1:Boolean) : void
      {
         if(param1)
         {
            if(!this._expImg)
            {
               this._expImg = UIManager.getUISkin("gemExpBall");
               this._expImg.x = 500;
               this._expImg.y = 266;
               this.addChild(this._expImg);
            }
            if(!this._expLabel)
            {
               this._expLabel = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
               this._expLabel.x = this._expImg.x + this._expImg.width + 2;
               this._expLabel.y = 270;
               this.addChild(this._expLabel);
            }
            this._expLabel.text = String(MainData.getInstance().userData.gem_exp);
            this.equip.pourBtn.setToolTip(Globalization.getString("gem.24"));
            this.bagEquList.pourBtn.setToolTip(Globalization.getString("gem.24"));
         }
         else
         {
            this.equip.pourBtn.setToolTip(Globalization.getString("gem.16"));
            this.bagEquList.pourBtn.setToolTip(Globalization.getString("gem.16"));
         }
      }
      
      override public function get posHeight() : Number
      {
         return 525;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GemInlayMediator.NAME);
      }
   }
}

