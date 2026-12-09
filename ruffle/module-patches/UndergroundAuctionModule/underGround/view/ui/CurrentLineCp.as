package underGround.view.ui
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.underGround.UnderGroundBidXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class CurrentLineCp extends UISprite
   {
      
      public var stIcon:Slot;
      
      public var itNameLb:Label;
      
      private var startPriceCp:GoldComp;
      
      private var highPriceCp:GoldComp;
      
      private var highNameLb:Label;
      
      private var myGoldCp:GoldComp;
      
      private var addGoldTp:TextInput;
      
      private var addPriceBtn:ImgButton;
      
      public var index_id:int;
      
      public var id:int;
      
      public var startGetBtn:ImgButton;
      
      public var addGold:int;
      
      private var noHighIcon:UISkin;
      
      private var nextTimeIcon:UISkin;
      
      private var dealIcon:UISkin;
      
      private var noPriceIcon:UISkin;
      
      private var noMyPriceIcon:UISkin;
      
      public var enterItemId:int;
      
      public var enterItemNum:int;
      
      public var enterStartPrice:int;
      
      private var itemEffect:MovieClip;
      
      private var nameTipSp:UISprite;
      
      private var dayStartTime:String;
      
      private var dayEndTime:String;
      
      private var priceSucIcon:ImgButton;
      
      private var priceFailIcon:UISkin;
      
      public function CurrentLineCp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("bg_underGround");
         _loc1_.width = 730;
         _loc1_.height = 60;
         addChild(_loc1_);
         this.stIcon = new Slot();
         this.stIcon.x = _loc1_.x + 5;
         this.stIcon.y = _loc1_.y + 5;
         addChild(this.stIcon);
         this.itNameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.itNameLb.x = this.stIcon.x + 55;
         this.itNameLb.y = _loc1_.y + 23;
         addChild(this.itNameLb);
         this.startPriceCp = new GoldComp();
         this.startPriceCp.x = this.stIcon.x + 185;
         this.startPriceCp.y = _loc1_.y + 23;
         addChild(this.startPriceCp);
         this.highPriceCp = new GoldComp();
         this.highPriceCp.x = this.startPriceCp.x + 100;
         this.highPriceCp.y = _loc1_.y + 23;
         addChild(this.highPriceCp);
         this.nameTipSp = new UISprite();
         addChild(this.nameTipSp);
         this.highNameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.nameTipSp.x = this.highPriceCp.x + 90;
         this.nameTipSp.y = _loc1_.y + 23;
         this.nameTipSp.addChild(this.highNameLb);
         this.myGoldCp = new GoldComp();
         this.myGoldCp.x = this.highPriceCp.x + 235;
         this.myGoldCp.y = _loc1_.y + 23;
         addChild(this.myGoldCp);
         this.addGoldTp = new TextInput("",55,TextFormatLib.format_0xffed89_12px);
         this.addGoldTp.x = this.myGoldCp.x + 70;
         this.addGoldTp.y = _loc1_.y + 23;
         this.addGoldTp.restrict = "0-9";
         this.addGoldTp.addEventListener(Event.CHANGE,this.onGoldChangeHandler);
         addChild(this.addGoldTp);
         this.startGetBtn = new ImgButton(UIManager.getMultiUISkin("underGroundStartPriceBtn"));
         this.startGetBtn.x = this.addGoldTp.x - 5;
         this.startGetBtn.y = _loc1_.y + 3;
         addChild(this.startGetBtn);
         this.startGetBtn.addEventListener(MouseEvent.CLICK,this.alertPriceHandler);
         this.priceSucIcon = new ImgButton(UIManager.getMultiUISkin("underGroundSuc"));
         this.priceSucIcon.x = this.startGetBtn.x;
         this.priceSucIcon.y = this.startGetBtn.y;
         addChild(this.priceSucIcon);
         this.priceSucIcon.mouseEnabled = false;
         this.priceSucIcon.mouseChildren = false;
         this.priceSucIcon.visible = false;
         this.priceFailIcon = UIManager.getUISkin("underGroundFail");
         this.priceFailIcon.x = this.startGetBtn.x + 25;
         this.priceFailIcon.y = this.startGetBtn.y;
         addChild(this.priceFailIcon);
         this.priceFailIcon.visible = false;
         this.addPriceBtn = new ImgButton(UIManager.getMultiUISkin("underGroundAddPriceBtn"));
         this.addPriceBtn.x = this.addGoldTp.x + 48;
         this.addPriceBtn.y = _loc1_.y + 3;
         addChild(this.addPriceBtn);
         this.addPriceBtn.addEventListener(MouseEvent.CLICK,this.addPriceHandler);
         this.noHighIcon = UIManager.getUISkin("underGroundNo");
         this.noHighIcon.x = _loc1_.x + 300;
         this.noHighIcon.y = _loc1_.y + 10;
         this.noHighIcon.visible = false;
         addChild(this.noHighIcon);
         this.nextTimeIcon = UIManager.getUISkin("underGroundNext");
         this.nextTimeIcon.x = _loc1_.x + 123;
         this.nextTimeIcon.y = _loc1_.y + 2;
         this.nextTimeIcon.visible = false;
         addChild(this.nextTimeIcon);
         this.dealIcon = UIManager.getUISkin("underGroundDeal");
         this.dealIcon.x = _loc1_.x + 123;
         this.dealIcon.y = _loc1_.y + 2;
         this.dealIcon.visible = false;
         addChild(this.dealIcon);
         this.noPriceIcon = UIManager.getUISkin("underGroundNoPrice");
         this.noPriceIcon.x = _loc1_.x + 380;
         this.noPriceIcon.y = _loc1_.y + 10;
         this.noPriceIcon.visible = false;
         addChild(this.noPriceIcon);
         this.noMyPriceIcon = UIManager.getUISkin("underGroundNo");
         this.noMyPriceIcon.x = _loc1_.x + 535;
         this.noMyPriceIcon.y = _loc1_.y + 10;
         this.noMyPriceIcon.visible = false;
         addChild(this.noMyPriceIcon);
         this.itemEffect = AssetManager.getMc("price_effect");
         this.itemEffect.x = this.stIcon.x + 23;
         this.itemEffect.y = this.stIcon.y + 23;
         addChild(this.itemEffect);
         this.itemEffect.stop();
         this.itemEffect.mouseChildren = false;
         this.itemEffect.mouseEnabled = false;
         this.itemEffect.visible = false;
      }
      
      private function addPriceHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.canPriceB())
         {
            if(this.addGold > MainData.getInstance().userData.gold_num)
            {
               this.addGold = MainData.getInstance().userData.gold_num;
            }
            if(this.addGold <= 0)
            {
               _loc2_ = Globalization.getString("underGroundShop.30");
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc2_,
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "offsetX":100,
                  "offsetY":-90
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.TO_ADDPRICE_BUYITEM,param1.currentTarget.parent);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("underGroundShop.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "offsetX":100,
               "offsetY":-90
            });
         }
      }
      
      private function alertPriceHandler(param1:MouseEvent) : void
      {
         var _loc2_:StartPriceEnterWin = null;
         if(this.canPriceB())
         {
            _loc2_ = new StartPriceEnterWin();
            _loc2_.setPriceInfo(param1.currentTarget.parent);
            PopUpCenter.addPopUp(StartPriceEnterWin.NAME,_loc2_,true,true);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("underGroundShop.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "offsetX":100,
               "offsetY":-90
            });
         }
      }
      
      private function canPriceB() : Boolean
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         if(this.dayStartTime == null)
         {
            _loc5_ = UnderGroundBidXmlManager.instance.getXmlNameStr(UnderGroundBidXmlManager.instance.curIdIndex.toString(),"opentime");
            _loc6_ = _loc5_.split("|");
            this.dayStartTime = _loc6_[0];
            this.dayEndTime = _loc6_[1];
         }
         var _loc1_:Number = Number(StringToDate.praseTimeStrToNum(this.dayStartTime));
         var _loc2_:Number = Number(StringToDate.praseTimeStrToNum(this.dayEndTime));
         var _loc3_:Boolean = false;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc1_ < _loc4_ && _loc4_ < _loc2_)
         {
            _loc3_ = true;
         }
         return _loc3_;
      }
      
      private function isEndTime() : Boolean
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         if(this.dayStartTime == null)
         {
            _loc5_ = UnderGroundBidXmlManager.instance.getXmlNameStr(UnderGroundBidXmlManager.instance.curIdIndex.toString(),"opentime");
            _loc6_ = _loc5_.split("|");
            this.dayStartTime = _loc6_[0];
            this.dayEndTime = _loc6_[1];
         }
         var _loc1_:Number = Number(StringToDate.praseTimeStrToNum(this.dayStartTime));
         var _loc2_:Number = Number(StringToDate.praseTimeStrToNum(this.dayEndTime));
         var _loc3_:Boolean = true;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc4_ < _loc2_)
         {
            _loc3_ = false;
         }
         return _loc3_;
      }
      
      private function onGoldChangeHandler(param1:Event) : void
      {
         var _loc2_:int = int(param1.currentTarget.text);
         var _loc3_:Number = Number(MainData.getInstance().userData.gold_num);
         if(_loc2_ > _loc3_)
         {
            _loc2_ = _loc3_;
         }
         this.addGold = _loc2_;
         this.addGoldTp.text = "" + _loc2_;
      }
      
      public function refreshData(param1:Object) : void
      {
         var _loc15_:String = null;
         this.id = param1.id;
         this.index_id = param1.index_id;
         var _loc2_:int = this.enterItemId = int(param1.item_id);
         var _loc3_:int = this.enterItemNum = int(param1.num);
         var _loc4_:SlotTemplete = new SlotTemplete();
         var _loc5_:int = this.enterStartPrice = param1.start_price;
         var _loc6_:int = int(param1.current_top_price);
         var _loc7_:int = int(param1.current_auction);
         var _loc8_:String = param1.uname;
         var _loc9_:String = param1.server_id;
         var _loc10_:String = param1.server_name;
         var _loc11_:int = int(param1.uuid);
         var _loc12_:int = int(param1.myUuid);
         var _loc13_:* = ItemManager.getInstance().getItemTemplate(String(_loc2_));
         _loc4_.tempID = _loc2_;
         _loc4_.num = _loc3_;
         this.itNameLb.text = _loc13_.name + "*" + _loc3_.toString();
         this.stIcon.setItem(_loc4_,false,false,false,false);
         this.startPriceCp.refreshGoldNum(int(_loc5_));
         this.highPriceCp.refreshGoldNum(_loc6_);
         this.myGoldCp.refreshGoldNum(_loc7_);
         var _loc14_:int = _loc8_.indexOf(".s");
         if(_loc14_ == -1)
         {
            this.highNameLb.text = _loc8_ + ".s" + _loc9_;
         }
         else
         {
            _loc15_ = _loc8_.slice(0,_loc14_);
            this.highNameLb.text = _loc15_ + ".s" + _loc9_;
         }
         this.nameTipSp.setToolTip(_loc10_);
         if(_loc7_ == 0)
         {
            if(this.isEndTime())
            {
               this.startGetBtn.visible = false;
            }
            else
            {
               this.startGetBtn.visible = true;
            }
            this.noMyPriceIcon.visible = true;
            this.myGoldCp.visible = false;
            this.addPriceBtn.visible = false;
            this.addGoldTp.visible = false;
            this.itemEffect.visible = false;
            this.itemEffect.stop();
         }
         else
         {
            this.startGetBtn.visible = false;
            this.noMyPriceIcon.visible = false;
            this.myGoldCp.visible = true;
            this.addPriceBtn.visible = true;
            this.addGoldTp.visible = true;
            this.itemEffect.visible = true;
            this.itemEffect.play();
         }
         if(_loc6_ == 0)
         {
            this.highNameLb.visible = false;
            this.highPriceCp.visible = false;
            this.noHighIcon.visible = true;
            this.noPriceIcon.visible = true;
         }
         else
         {
            this.highNameLb.visible = true;
            this.highPriceCp.visible = true;
            this.noHighIcon.visible = false;
            this.noPriceIcon.visible = false;
         }
         if(this.isEndTime())
         {
            if(_loc6_ == 0)
            {
               this.nextTimeIcon.visible = true;
               this.dealIcon.visible = false;
            }
            else
            {
               this.dealIcon.visible = true;
               this.nextTimeIcon.visible = false;
            }
            if(_loc7_ != 0)
            {
               this.addPriceBtn.visible = false;
               this.addGoldTp.visible = false;
               if(_loc11_ == _loc12_)
               {
                  this.priceSucIcon.visible = true;
                  this.priceFailIcon.visible = false;
                  this.itemEffect.visible = true;
               }
               else
               {
                  this.priceFailIcon.visible = true;
                  this.priceSucIcon.visible = false;
                  this.itemEffect.visible = false;
               }
            }
         }
      }
   }
}

