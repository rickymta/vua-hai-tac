package scratch.view
{
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import scratch.mediator.ScratchCardWinMediator;
   import scratch.util.ScratchSlot;
   import util.Globalization;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class ScratchCardActWindow extends PopUpWindow
   {
      
      private var maxItemNum:int = 5;
      
      public var tenSlotArr:Array = [];
      
      public var fifSlotArr:Array = [];
      
      public var hundredSlotArr:Array = [];
      
      public var tenPositionArr:Array = [[120,254],[175,254],[230,254],[285,254],[340,254]];
      
      public var fifPositionArr:Array = [[120,310],[175,310],[230,310],[285,310],[340,310]];
      
      public var hundredPositionArr:Array = [[120,366],[175,366],[230,366],[285,366],[340,366]];
      
      public var tenPrizeArr:Array = [];
      
      public var fifPrizeArr:Array = [];
      
      public var hundredPrizeArr:Array = [];
      
      public var tenUI:UISprite;
      
      public var fifUI:UISprite;
      
      public var hundredUI:UISprite;
      
      private var idIndex:int = 0;
      
      private var curPlayArr:Array = [];
      
      private var actTips:Label;
      
      private var refreshLb:Label;
      
      public var coutTimeLb:Label;
      
      public var scratchNumLb:Label;
      
      public var lookRewardBtn:ImgButton;
      
      public var comBtnComp:ScratchBtnComp;
      
      public var higtBtnComp:ScratchBtnComp;
      
      public var extreBtnComp:ScratchBtnComp;
      
      public var lastDesLb:Label;
      
      public var lastNumLb:Label;
      
      public var maxCardNum:int;
      
      public var addCardCostGoldNum:int;
      
      public var scratchItemId:int;
      
      public var scratchItemNum:int;
      
      public var leftScratchNum:int;
      
      private var expBg:UISkin;
      
      private var expTitle:UISkin;
      
      private var compBg:UISkin;
      
      private var highQuanlityItemLightArr:Array = [];
      
      public function ScratchCardActWindow()
      {
         super(565,450);
         setTitleImageData(AssetManager.getImgData("scratchModuleTitle"),-20);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 8;
         _loc1_.y = 30;
         _loc1_.width = 550;
         _loc1_.height = 400;
         addChild(_loc1_);
         this.expBg = UIManager.getUISkin("scratchIconBg");
         this.expBg.x = _loc1_.x + 10;
         this.expBg.y = _loc1_.y + 6;
         addChild(this.expBg);
         this.expTitle = UIManager.getUISkin("scratchExpTxt");
         this.expTitle.x = this.expBg.x + 10;
         this.expTitle.y = this.expBg.y;
         addChild(this.expTitle);
         this.compBg = UIManager.getUISkin("scratchCompBg");
         this.compBg.x = _loc1_.x + 6;
         this.compBg.y = _loc1_.y + 220;
         addChild(this.compBg);
         var _loc2_:UISkin = UIManager.getUISkin("scratchCompBg");
         _loc2_.x = _loc1_.x + 6;
         _loc2_.y = this.compBg.y + 56;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("scratchCompBg");
         _loc3_.x = _loc1_.x + 6;
         _loc3_.y = _loc2_.y + 56;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("scratchHappyTxt");
         _loc4_.x = this.compBg.x + 6;
         _loc4_.y = this.compBg.y + 18;
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("scratchSurpTxt");
         _loc5_.x = _loc2_.x + 6;
         _loc5_.y = _loc2_.y + 18;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("scratchMostTxt");
         _loc6_.x = _loc3_.x + 6;
         _loc6_.y = _loc3_.y + 18;
         addChild(_loc6_);
         var _loc7_:TextFormat = new TextFormat("Verdana",12,65280);
         _loc7_.leading = 2;
         this.actTips = new Label("",_loc7_);
         this.actTips.width = 500;
         this.actTips.wordWrap = true;
         this.actTips.multiline = true;
         this.actTips.x = 30;
         this.actTips.y = 75;
         addChild(this.actTips);
         this.refreshLb = new Label("奖池刷新剩余时间",TextFormatLib.format_0xffb932_12px);
         this.refreshLb.x = 30;
         this.refreshLb.y = 180 + 40;
         addChild(this.refreshLb);
         this.coutTimeLb = new Label("",TextFormatLib.format_0xFF0000_12px);
         this.coutTimeLb.x = this.refreshLb.x + this.refreshLb.width;
         this.coutTimeLb.y = this.refreshLb.y;
         addChild(this.coutTimeLb);
         this.scratchNumLb = new Label("剩余刮刮卡数量",TextFormatLib.format_0xffb932_12px);
         this.scratchNumLb.x = this.refreshLb.x + 220;
         this.scratchNumLb.y = this.refreshLb.y;
         addChild(this.scratchNumLb);
         this.lastDesLb = new Label("",_loc7_);
         addChild(this.lastDesLb);
         this.lastNumLb = new Label("",_loc7_);
         addChild(this.lastNumLb);
         this.lookRewardBtn = new ImgButton(UIManager.getMultiUISkin("wantedLookAwardBtn"));
         this.lookRewardBtn.x = this.refreshLb.x + 350 + 88;
         this.lookRewardBtn.y = this.refreshLb.y - 40;
         addChild(this.lookRewardBtn);
         this.comBtnComp = new ScratchBtnComp("scratchHappySingleBtn","scratchHappyAllBtn",0);
         this.comBtnComp.x = 405;
         this.comBtnComp.y = 252;
         addChild(this.comBtnComp);
         this.higtBtnComp = new ScratchBtnComp("scratchSurSinleBtn","scratchSurAllBtn",1);
         this.higtBtnComp.x = this.comBtnComp.x;
         this.higtBtnComp.y = this.comBtnComp.y + 57;
         addChild(this.higtBtnComp);
         this.extreBtnComp = new ScratchBtnComp("scratchMostSingleBtn","scratchMostAllBtn",2);
         this.extreBtnComp.x = this.comBtnComp.x;
         this.extreBtnComp.y = this.higtBtnComp.y + 57;
         addChild(this.extreBtnComp);
         this.tenUI = new UISprite();
         addChild(this.tenUI);
         this.fifUI = new UISprite();
         addChild(this.fifUI);
         this.hundredUI = new UISprite();
         addChild(this.hundredUI);
         AppFacade.instance.registerMediator(new ScratchCardWinMediator(this));
      }
      
      public function initSlotArr(param1:int) : void
      {
         var _loc3_:ScratchSlot = null;
         if(param1 == 1)
         {
            this.tenSlotArr = [];
         }
         else if(param1 == 2)
         {
            this.fifSlotArr = [];
         }
         else
         {
            this.hundredSlotArr = [];
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.maxItemNum)
         {
            _loc3_ = new ScratchSlot();
            if(param1 == 1)
            {
               this.tenSlotArr.push(_loc3_);
            }
            else if(param1 == 2)
            {
               this.fifSlotArr.push(_loc3_);
            }
            else
            {
               this.hundredSlotArr.push(_loc3_);
            }
            _loc2_++;
         }
      }
      
      public function addScratchSlotItem(param1:Array, param2:Array, param3:int, param4:Array = null) : void
      {
         var _loc6_:ScratchSlot = null;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:SlotTemplete = null;
         if(param3 == 0)
         {
            while(this.tenUI.numChildren > 0)
            {
               this.tenUI.removeChildAt(0);
            }
         }
         else if(param3 == 1)
         {
            while(this.fifUI.numChildren > 0)
            {
               this.fifUI.removeChildAt(0);
            }
         }
         else
         {
            while(this.hundredUI.numChildren > 0)
            {
               this.hundredUI.removeChildAt(0);
            }
         }
         var _loc5_:int = 0;
         while(_loc5_ < this.maxItemNum)
         {
            _loc6_ = param1[_loc5_];
            _loc7_ = param4[_loc5_];
            _loc8_ = int(_loc7_.itemId);
            _loc9_ = int(_loc7_.itemNum);
            _loc10_ = new SlotTemplete();
            _loc10_.tempID = _loc8_;
            _loc6_.setItem(_loc10_,false,false,false,false);
            _loc6_._itemNum_txt.text = String(_loc9_);
            _loc6_.x = param2[_loc5_][0];
            _loc6_.y = param2[_loc5_][1];
            if(_loc7_.status != 0)
            {
               this.playHaveMC(_loc6_);
            }
            else
            {
               _loc6_.hasMC.stop();
               _loc6_.hasMC.visible = false;
            }
            if(param3 == 0)
            {
               this.tenUI.addChild(_loc6_);
            }
            else if(param3 == 1)
            {
               this.fifUI.addChild(_loc6_);
            }
            else
            {
               this.hundredUI.addChild(_loc6_);
            }
            if(this.highQuanlityItemLightArr.indexOf(String(_loc8_)) != -1)
            {
               _loc6_.hightEffect.visible = true;
               _loc6_.hightEffect.play();
            }
            else
            {
               _loc6_.hightEffect.visible = false;
               _loc6_.hightEffect.stop();
            }
            _loc5_++;
         }
      }
      
      private function playHaveMC(param1:ScratchSlot) : void
      {
         var playEnd:Function = null;
         var scratchSt:ScratchSlot = param1;
         playEnd = function():void
         {
            scratchSt.hasMC.stop();
         };
         scratchSt.hasMC.visible = true;
         Core.frameAdv.delayedCall(scratchSt.hasMC.totalFrames - 1,playEnd);
         scratchSt.hasMC.gotoAndPlay(1);
      }
      
      public function initXmlInfo() : void
      {
         var _loc1_:int = this.getAciTimeId(XmlManager.ScratchXml);
         var _loc2_:XML = XmlManager.ScratchXml.Scratch[_loc1_];
         this.maxCardNum = int(_loc2_.@ScratchMaxCard);
         this.addCardCostGoldNum = int(_loc2_.@costGold);
         this.scratchItemId = int(_loc2_.@item_id);
         this.highQuanlityItemLightArr = [];
         var _loc3_:String = _loc2_.@valuableitems;
         this.highQuanlityItemLightArr = _loc3_.split("|");
         var _loc4_:int = int(_loc2_.@des_id);
         var _loc5_:String = _loc2_.@description;
         this.actTips.htmlText = decodeURIComponent(_loc5_.replace(/\\n/g,"\n"));
         this.scratchItemNum = MainData.getInstance().bagData.getNumItemByItemTemplate(this.scratchItemId);
         this.scratchNumLb.text = StringUtil.substitute(Globalization.getString("scratchModule.2"),this.scratchItemNum);
         this.lastDesLb.text = StringUtil.substitute(Globalization.getString("scratchModule.1"),_loc4_,this.maxCardNum);
         this.lastDesLb.x = this.actTips.x;
         this.lastDesLb.y = this.actTips.y + this.actTips.height;
      }
      
      public function updateScratchNum() : void
      {
         this.lastNumLb.text = this.leftScratchNum + Globalization.getString("hero.41");
         this.lastNumLb.x = this.lastDesLb.x + this.lastDesLb.width;
         this.lastNumLb.y = this.lastDesLb.y;
         this.scratchItemNum = MainData.getInstance().bagData.getNumItemByItemTemplate(this.scratchItemId);
         this.scratchNumLb.text = StringUtil.substitute(Globalization.getString("scratchModule.2"),this.scratchItemNum);
      }
      
      public function getAciTimeId(param1:XML) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@opentime)));
            _loc6_ = Number(ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@endtime)));
            _loc7_ = Number(TimeManager.getInstance().getTime());
            if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         this.kill();
         AppFacade.instance.removeMediator(ScratchCardWinMediator.NAME);
         super.dispose();
      }
      
      private function kill() : void
      {
         this.tenPositionArr = [];
         this.fifPositionArr = [];
         this.hundredPositionArr = [];
         this.tenPrizeArr = [];
         this.fifPrizeArr = [];
         this.hundredPrizeArr = [];
         this.tenSlotArr = [];
         this.fifSlotArr = [];
         this.hundredSlotArr = [];
         while(this.tenUI.numChildren > 0)
         {
            this.tenUI.removeChildAt(0);
         }
         while(this.fifUI.numChildren > 0)
         {
            this.fifUI.removeChildAt(0);
         }
         while(this.hundredUI.numChildren > 0)
         {
            this.hundredUI.removeChildAt(0);
         }
      }
   }
}

