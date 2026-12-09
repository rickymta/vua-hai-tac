package expeditionWord.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.WindowModel;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ExpeditionGoldPrizeWin extends WindowModel
   {
      
      public static const NAME:String = "ExpeditionGoldPrizeWin";
      
      private var titleBg:UISkin;
      
      private var panelBg:UISkin;
      
      private var sp:UISprite;
      
      private var goldBg:UISkin;
      
      private var goldTitle:UISkin;
      
      private var nomalTitle:UISkin;
      
      private var goldBoxItems:UIBox;
      
      private var nomalBg:UISkin;
      
      private var nomalBoxItems:UIBox;
      
      private var goldBox:MovieClip;
      
      private var openbox:MovieClip;
      
      private var shengyuTimes:Label;
      
      private var comeTansuoBtn:Button;
      
      private var comeTansuoTimesBtn:Button;
      
      private var returnBtn:Button;
      
      private var prizeSp:UISprite;
      
      private var prizeBox:UIBox;
      
      private var continueBtn:Button;
      
      private var likaiBtn:Button;
      
      private var tansuoTims:int;
      
      private var costGold:Label;
      
      private var costGoldNum:int;
      
      private var itemData:Object;
      
      private var _horPage:BigPageNavigator;
      
      private var _horGoldPage:BigPageNavigator;
      
      public function ExpeditionGoldPrizeWin()
      {
         super();
         this.allowDrag = false;
         this.panelBg = UIManager.getUISkin("BloodWarIcon6");
         this.panelBg.setSize(1100,330);
         addChild(this.panelBg);
         this.sp = new UISprite();
         this.sp.visible = false;
         this.sp.x = 60;
         addChild(this.sp);
         this.prizeSp = new UISprite();
         this.prizeSp.visible = true;
         this.prizeSp.x = 60;
         addChild(this.prizeSp);
         this.titleBg = UIManager.getUISkin("expeditionItemTitle");
         this.titleBg.x = 409;
         this.titleBg.y = -55;
         this.prizeSp.addChild(this.titleBg);
         this.openbox = AssetManager.getMc("expeditionBoxOpen");
         this.openbox.stop();
         this.openbox.x = 504;
         this.openbox.y = 135;
         this.prizeSp.addChild(this.openbox);
         this.prizeBox = new UIBox();
         this.prizeBox.rowMaxChildrenNumber = 1;
         this.prizeBox.rowSpace = 20;
         this.prizeBox.x = 450;
         this.prizeBox.y = 104;
         this.prizeSp.addChild(this.prizeBox);
         this.continueBtn = new Button(Globalization.getString("expeditionWorld.2"),TextFormatLib.format_0xFFB932_12px_songti,100,UIManager.getMultiUISkin("btn_normal"));
         this.continueBtn.x = 373;
         this.continueBtn.y = 280;
         this.prizeSp.addChild(this.continueBtn);
         this.continueBtn.visible = false;
         this.continueBtn.addEventListener(MouseEvent.CLICK,this.continueHandler);
         this.likaiBtn = new Button(Globalization.getString("expeditionWorld.3"),TextFormatLib.format_0xFFB932_12px_songti,100,UIManager.getMultiUISkin("btn_normal"));
         this.likaiBtn.x = 543;
         this.likaiBtn.y = 280;
         this.prizeSp.addChild(this.likaiBtn);
         this.likaiBtn.visible = false;
         this.likaiBtn.addEventListener(MouseEvent.CLICK,this.returnHandler);
         this.titleBg = UIManager.getUISkin("expeditionItemBoxGoldTitle");
         this.titleBg.x = 410;
         this.titleBg.y = -55;
         this.sp.addChild(this.titleBg);
         this.goldBg = UIManager.getUISkin("expeditionGoldBg");
         this.goldBg.setSize(222,116);
         this.goldBg.x = 100;
         this.goldBg.y = 70;
         this.sp.addChild(this.goldBg);
         this.goldTitle = UIManager.getUISkin("expeditionGoldItem");
         this.goldTitle.x = 160;
         this.goldTitle.y = 65;
         this.sp.addChild(this.goldTitle);
         this.goldBoxItems = new UIBox();
         this.goldBoxItems.rowMaxChildrenNumber = 1;
         this.goldBoxItems.rowSpace = 15;
         this.goldBoxItems.x = 125;
         this.goldBoxItems.y = 110;
         this.sp.addChild(this.goldBoxItems);
         this.goldBox = AssetManager.getMc("ExpeditionBoxEffect");
         this.goldBox.play();
         this.goldBox.x = 504;
         this.goldBox.y = 135;
         this.sp.addChild(this.goldBox);
         this.nomalBg = UIManager.getUISkin("expeditionGoldBg");
         this.nomalBg.setSize(222,116);
         this.nomalBg.x = 690;
         this.nomalBg.y = 70;
         this.sp.addChild(this.nomalBg);
         this.nomalTitle = UIManager.getUISkin("expeditionItem");
         this.nomalTitle.x = 750;
         this.nomalTitle.y = 65;
         this.sp.addChild(this.nomalTitle);
         this.nomalBoxItems = new UIBox();
         this.nomalBoxItems.rowMaxChildrenNumber = 1;
         this.nomalBoxItems.rowSpace = 15;
         this.nomalBoxItems.x = 715;
         this.nomalBoxItems.y = 110;
         this.sp.addChild(this.nomalBoxItems);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.setSize(210,25);
         _loc1_.x = 400;
         _loc1_.y = 230;
         this.sp.addChild(_loc1_);
         this.shengyuTimes = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.shengyuTimes.x = 450;
         this.shengyuTimes.y = 233;
         this.sp.addChild(this.shengyuTimes);
         this.comeTansuoBtn = new Button(Globalization.getString("expeditionWorld.4"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("btn_normal"));
         this.comeTansuoBtn.x = 380;
         this.comeTansuoBtn.y = 277;
         this.sp.addChild(this.comeTansuoBtn);
         this.comeTansuoBtn.addEventListener(MouseEvent.CLICK,this.comeTansuoHanadler);
         this.comeTansuoTimesBtn = new Button(Globalization.getString("expeditionWorld.75"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("btn_normal"));
         this.comeTansuoTimesBtn.x = 465;
         this.comeTansuoTimesBtn.y = 277;
         this.sp.addChild(this.comeTansuoTimesBtn);
         this.comeTansuoTimesBtn.addEventListener(MouseEvent.CLICK,this.comeTansuoTimesHandler);
         var _loc2_:UISkin = UIManager.getUISkin("gold");
         _loc2_.x = 400;
         _loc2_.y = 307;
         this.sp.addChild(_loc2_);
         this.costGold = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.costGold.x = 420;
         this.costGold.y = 304;
         this.sp.addChild(this.costGold);
         this.returnBtn = new Button(Globalization.getString("expeditionWorld.3"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("btn_normal"));
         this.returnBtn.x = 550;
         this.returnBtn.y = 277;
         this.sp.addChild(this.returnBtn);
         this.returnBtn.addEventListener(MouseEvent.CLICK,this.returnHandler);
      }
      
      private function comeTansuoTimesHandler(param1:MouseEvent) : void
      {
         var _loc2_:ExpeditionWordBatchTansuoWindow = new ExpeditionWordBatchTansuoWindow(this.tansuoTims,this.tansuoTimesHandler);
         PopUpCenter.addPopUp(ExpeditionWordBatchTansuoWindow.NAME,_loc2_,true,true);
      }
      
      public function tansuoTimesHandler(param1:int, param2:int) : void
      {
         if(MainData.getInstance().userData.gold_num < param2)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.6"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            return;
         }
         if(param1 > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_STRONG_WORLD_GOLD_BUYTIMESBOX,{
               "time":param1,
               "gold":param2
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("expeditionWorld.7"),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      private function onPageGoldChange(param1:PageNavigatorEvent) : void
      {
         var _loc2_:XML = XmlManager.strongWorldXml.children()[0];
         var _loc3_:Array = String(_loc2_.@betterPerview).split(",");
         this.updateGoldSlot(_loc3_);
      }
      
      private function updateGoldSlot(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Slot = null;
         var _loc7_:SlotTemplete = null;
         while(this.goldBoxItems.numChildren)
         {
            this.goldBoxItems.removeChildAt(0);
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         if(param1.length > 3)
         {
            if(!this._horGoldPage)
            {
               this._horGoldPage = new BigPageNavigator(185,50,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horGoldPage.x = 106;
               this._horGoldPage.y = 109;
               this.sp.addChild(this._horGoldPage);
               this._horGoldPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageGoldChange);
               this._horGoldPage.totalPage = Math.ceil(param1.length / 3);
            }
            if(this._horGoldPage)
            {
               this._horGoldPage.visible = true;
            }
            _loc4_ = int(this._horGoldPage.currentPage);
            _loc5_ = int(this._horGoldPage.totalPage);
            _loc2_ = (_loc4_ - 1) * 3;
            _loc3_ = _loc4_ == _loc5_ ? int(param1.length) : int(_loc4_ * 3);
         }
         else if(this._horGoldPage)
         {
            this._horGoldPage.visible = false;
         }
         while(_loc2_ < _loc3_)
         {
            _loc6_ = new Slot();
            _loc7_ = new SlotTemplete();
            _loc6_ = new Slot();
            _loc7_.tempID = param1[_loc2_];
            _loc6_.setItem(_loc7_,false,false,false,false);
            this.goldBoxItems.addChild(_loc6_);
            _loc2_++;
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         var _loc2_:XML = XmlManager.strongWorldXml.children()[0];
         var _loc3_:Array = String(_loc2_.@normalPerview).split(",");
         this.updateSlot(_loc3_);
      }
      
      private function updateSlot(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Slot = null;
         var _loc8_:SlotTemplete = null;
         while(this.nomalBoxItems.numChildren)
         {
            this.nomalBoxItems.removeChildAt(0);
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         if(param1.length > 3)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(187,50,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.x = 697;
               this._horPage.y = 109;
               this.sp.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(param1.length / 3);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            _loc5_ = int(this._horPage.currentPage);
            _loc6_ = int(this._horPage.totalPage);
            _loc2_ = (_loc5_ - 1) * 3;
            _loc3_ = _loc5_ == _loc6_ ? int(param1.length) : int(_loc5_ * 3);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         var _loc4_:int = int(MainData.getInstance().groupData.roleModle.level);
         while(_loc2_ < _loc3_)
         {
            _loc7_ = new Slot();
            _loc8_ = new SlotTemplete();
            _loc7_ = new Slot();
            _loc8_.tempID = param1[_loc2_];
            _loc7_.setItem(_loc8_,false,false,false,false);
            this.nomalBoxItems.addChild(_loc7_);
            _loc2_++;
         }
      }
      
      private function returnHandler(param1:MouseEvent) : void
      {
         this.closePanl();
         AppFacade.instance.sendNotification(NoticeConst.CS_STRONG_WORLD_ISHASBUFF);
      }
      
      private function continueHandler(param1:MouseEvent) : void
      {
         this.sp.visible = true;
         this.prizeSp.visible = false;
      }
      
      private function comeTansuoHanadler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var event:MouseEvent = param1;
         if(!MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_STRENGTH_WORLD_PRIZE))
         {
            _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
            {
               var pop:ConfirmSwitchShowWindow = null;
               var dt:Array = null;
               var _check:Function = null;
               var popTXT:String = param1;
               var note:String = param2;
               var node:int = param3;
               var onlyName:String = param4;
               _check = function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               };
               pop = PopUpCenter.confirmSwitchShowWin(Core.guideView,onlyName,popTXT,compositionFun,null,0,false);
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            };
            _confirmPOP(StringUtil.substitute(Globalization.getString("expeditionWorld.5"),this.costGoldNum),NoticeConst.CS_STRONG_WORLD_GOLD_BUYBOX,CloseNoticeFuncNode.NODE_STRENGTH_WORLD_PRIZE,"NODE_STRENGTH_WORLD_PRIZE");
         }
         else
         {
            this.compositionFun();
         }
      }
      
      private function compositionFun() : void
      {
         if(MainData.getInstance().userData.gold_num < this.costGoldNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.tansuoTims > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_STRONG_WORLD_GOLD_BUYBOX,this.costGoldNum);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("expeditionWorld.7"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function playMovie() : void
      {
         var _loc1_:* = undefined;
         var _loc2_:Slot = null;
         var _loc3_:SlotTemplete = null;
         this.openbox.gotoAndStop(this.openbox.totalFrames);
         this.continueBtn.visible = true;
         this.likaiBtn.visible = true;
         for(_loc1_ in this.itemData.items)
         {
            _loc2_ = new Slot();
            _loc3_ = new SlotTemplete();
            _loc3_.tempID = _loc1_;
            _loc3_.num = this.itemData.items[_loc1_];
            _loc2_.setItem(_loc3_,false,false,false,false);
            this.prizeBox.addChild(_loc2_);
         }
      }
      
      public function updateDatas(param1:Object, param2:int) : void
      {
         var xml:XML = null;
         var cost:Array = null;
         var vipLv:int = 0;
         var xmlVip:XML = null;
         var win:GetItemWindow = null;
         var data:Object = param1;
         var times:int = param2;
         this.sp.visible = true;
         this.prizeSp.visible = false;
         this.tansuoTims -= times;
         this.shengyuTimes.text = StringUtil.substitute(Globalization.getString("expeditionWorld.8"),this.tansuoTims);
         xml = XmlManager.strongWorldXml.children()[0];
         cost = String(xml.@buyChestCost).split(",");
         vipLv = int(MainData.getInstance().userData.vip);
         xmlVip = XmlManager.vipConfing.elements().(@level == vipLv)[0];
         if(int(xmlVip.@expeditionNum) - this.tansuoTims > cost.length - 1)
         {
            this.costGoldNum = int(String(cost[cost.length - 1]).split("|")[1]);
         }
         else
         {
            this.costGoldNum = int(String(cost[int(xmlVip.@expeditionNum) - this.tansuoTims]).split("|")[1]);
         }
         this.costGold.text = String(this.costGoldNum);
         win = new GetItemWindow(data.items);
         PopUpCenter.addPopUp(GetItemWindow.NAME,win,true,true);
      }
      
      public function updateData(param1:Object) : void
      {
         var xml:XML;
         var cost:Array;
         var vipLv:int;
         var xmlVip:XML;
         var data:Object = param1;
         this.sp.visible = false;
         this.prizeSp.visible = true;
         this.continueBtn.visible = false;
         this.likaiBtn.visible = false;
         while(this.prizeBox.numChildren)
         {
            this.prizeBox.removeChildAt(0);
         }
         this.openbox.play();
         this.openbox.addFrameScript(this.openbox.totalFrames - 1,this.playMovie);
         this.itemData = data;
         --this.tansuoTims;
         this.shengyuTimes.text = StringUtil.substitute(Globalization.getString("expeditionWorld.8"),this.tansuoTims);
         xml = XmlManager.strongWorldXml.children()[0];
         cost = String(xml.@buyChestCost).split(",");
         vipLv = int(MainData.getInstance().userData.vip);
         xmlVip = XmlManager.vipConfing.elements().(@level == vipLv)[0];
         if(int(xmlVip.@expeditionNum) - this.tansuoTims > cost.length - 1)
         {
            this.costGoldNum = int(String(cost[cost.length - 1]).split("|")[1]);
         }
         else
         {
            this.costGoldNum = int(String(cost[int(xmlVip.@expeditionNum) - this.tansuoTims]).split("|")[1]);
         }
         this.costGold.text = String(this.costGoldNum);
      }
      
      public function setGoldData(param1:Object) : void
      {
         var xml:XML = null;
         var normalPerview:Array = null;
         var cost:Array = null;
         var vipLv:int = 0;
         var xmlVip:XML = null;
         var betterPerview:Array = null;
         var data:Object = param1;
         this.sp.visible = true;
         this.prizeSp.visible = false;
         this.tansuoTims = int(data.buyTimes);
         this.shengyuTimes.text = StringUtil.substitute(Globalization.getString("expeditionWorld.8"),data.buyTimes);
         xml = XmlManager.strongWorldXml.children()[0];
         normalPerview = String(xml.@normalPerview).split(",");
         this.updateSlot(normalPerview);
         cost = String(xml.@buyChestCost).split(",");
         vipLv = int(MainData.getInstance().userData.vip);
         xmlVip = XmlManager.vipConfing.elements().(@level == vipLv)[0];
         if(int(xmlVip.@expeditionNum) - this.tansuoTims > cost.length)
         {
            this.costGoldNum = int(String(cost[cost.length - 1]).split("|")[1]);
         }
         else
         {
            this.costGoldNum = int(String(cost[int(xmlVip.@expeditionNum) - this.tansuoTims]).split("|")[1]);
         }
         this.costGold.text = String(this.costGoldNum);
         betterPerview = String(xml.@betterPerview).split(",");
         this.updateGoldSlot(betterPerview);
      }
      
      public function closePanl() : void
      {
         this.close();
         this.openbox.stop();
         this.openbox.parent && this.openbox.parent.removeChild(this.openbox);
         this.openbox = null;
         this.goldBox.stop();
         this.goldBox.parent && this.goldBox.parent.removeChild(this.goldBox);
         this.goldBox = null;
      }
   }
}

