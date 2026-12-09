package blacksmith.ui.treasureRefresh
{
   import blacksmith.events.ShiftEvent;
   import blacksmith.manage.TreasureSmithManager;
   import blacksmith.mc.ItemIcon;
   import blacksmith.mc.RadioSprite;
   import blacksmith.mc.SealTransferItemMC;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TreasureTransferPanel extends Sprite
   {
      
      private static const WIDTH:int = 632;
      
      private static const HEIGHT:int = 305;
      
      public static const SHIFT_FREE:int = 0;
      
      public static const SHIFT_GOLD:int = 1;
      
      public static const SHIFT_ITEM:int = 2;
      
      private var _leftItemMc:SealTransferItemMC;
      
      private var _rightItemMc:SealTransferItemMC;
      
      private var _radioFreeShift:RadioSprite;
      
      private var _freeShiftTxt:Label;
      
      private var _radioGoldShift:RadioSprite;
      
      private var _goldShiftTxt:Label;
      
      private var _radioItemShift:RadioSprite;
      
      private var _itemShiftTxt:Label;
      
      public var selectedShiftIndex:int = 0;
      
      private var _costEnergyLabel:Label;
      
      private var _costBellyLabel:Label;
      
      private var _trasnferBtn:Button;
      
      public function TreasureTransferPanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(WIDTH,HEIGHT);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("treasureSmith.45"),TextFormatLib.format_0xebce82_12px);
         _loc2_.width = WIDTH;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.y = 3;
         this.addChild(_loc2_);
         this._leftItemMc = new SealTransferItemMC(215,270);
         this._leftItemMc.x = 10;
         this._leftItemMc.y = 26;
         this.addChild(this._leftItemMc);
         var _loc3_:UISkin = UIManager.getUISkin("arrow");
         _loc3_.x = 225;
         _loc3_.y = 130;
         this.addChild(_loc3_);
         this._rightItemMc = new SealTransferItemMC(378,270,2);
         this._rightItemMc.x = 248;
         this._rightItemMc.y = 26;
         this.addChild(this._rightItemMc);
         var _loc4_:Icon = new Icon();
         _loc4_.x = 4;
         _loc4_.y = HEIGHT + 2;
         _loc4_.setData(UrlManager.getTreasureSmithIMG("stoveSmith"));
         this.addChild(_loc4_);
         var _loc5_:Sprite = new Sprite();
         _loc5_.y = 300;
         this.addChild(_loc5_);
         var _loc6_:String = Guid.getUID();
         this._radioFreeShift = new RadioSprite(SHIFT_FREE,Globalization.getString("blackSmith.27"),_loc6_,"text_bg_2",246,22,0);
         this._radioFreeShift.addEventListener(MouseEvent.CLICK,this.changeShiftRadioHandler);
         this._radioGoldShift = new RadioSprite(SHIFT_GOLD,Globalization.getString("blackSmith.28"),_loc6_,"text_bg_2",246,22,0);
         this._radioGoldShift.y = 26;
         _loc5_.addChild(this._radioGoldShift);
         this._radioGoldShift.addEventListener(MouseEvent.CLICK,this.changeShiftRadioHandler);
         this._radioItemShift = new RadioSprite(SHIFT_ITEM,Globalization.getString("blackSmith.29"),_loc6_,"text_bg_2",246,22,0);
         this._radioItemShift.y = 52;
         _loc5_.addChild(this._radioItemShift);
         this._radioItemShift.addEventListener(MouseEvent.CLICK,this.changeShiftRadioHandler);
         this._freeShiftTxt = this.createLabel(TextFormatLib.format_Verdana_0xFFB932_12px,null,115,1,140,"left");
         this._goldShiftTxt = this.createLabel(TextFormatLib.format_Verdana_0xFFB932_12px,null,115,1,140,"left");
         this._radioGoldShift.addChild(this._goldShiftTxt);
         this._itemShiftTxt = this.createLabel(TextFormatLib.format_Verdana_0xFFB932_12px,null,115,1,140,"left");
         this._radioItemShift.addChild(this._itemShiftTxt);
         _loc5_.x = WIDTH - _loc5_.width >> 1;
         var _loc7_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc7_.setSize(246,22);
         _loc7_.y = 78;
         _loc5_.addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("energy");
         _loc8_.x = 2;
         _loc8_.y = 80;
         _loc5_.addChild(_loc8_);
         this._costEnergyLabel = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px);
         this._costEnergyLabel.x = 28;
         this._costEnergyLabel.y = 78;
         _loc5_.addChild(this._costEnergyLabel);
         var _loc9_:UISkin = UIManager.getUISkin("belly");
         _loc9_.x = 130;
         _loc9_.y = 80;
         _loc5_.addChild(_loc9_);
         this._costBellyLabel = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px);
         this._costBellyLabel.x = 156;
         this._costBellyLabel.y = 78;
         _loc5_.addChild(this._costBellyLabel);
         this._trasnferBtn = new Button(Globalization.getString("fresh.22"),TextFormatLib.format_0xFFB932_12px,86);
         this._trasnferBtn.x = 84;
         this._trasnferBtn.y = 118;
         this._trasnferBtn.enabled = false;
         _loc5_.addChild(this._trasnferBtn);
         this._trasnferBtn.addEventListener(MouseEvent.CLICK,this.onTransferHandler);
         var _loc10_:Label = new Label(Globalization.getString("treasureSmith.46"),TextFormatLib.format_0xFF0000_12px);
         _loc10_.x = 46;
         _loc10_.y = 102;
         _loc5_.addChild(_loc10_);
         this._leftItemMc.itemIcon.addEventListener(ItemIcon.EVENT_DROPITEM,this.dropLeftShiftHandler);
         this._rightItemMc.itemIcon.addEventListener(ItemIcon.EVENT_DROPITEM,this.dropRightShiftedHandler);
         this._leftItemMc.addEventListener(ItemIcon.CLEARINFO,this.resetTransferBtnHandler);
         this._rightItemMc.addEventListener(ItemIcon.CLEARINFO,this.resetTransferBtnHandler);
      }
      
      private function onTransferHandler(param1:MouseEvent) : void
      {
         if(PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            return;
         }
         var _loc2_:Item = this._leftItemMc.itemIcon.dropItem;
         var _loc3_:Item = this._rightItemMc.itemIcon.dropItem;
         this.dispatchEvent(new ShiftEvent(ShiftEvent.SHIFT_POTENTIALITY,_loc2_.item_id,_loc3_.item_id,this.selectedShiftIndex));
      }
      
      private function createLabel(param1:TextFormat, param2:Array, param3:int, param4:int, param5:int = 0, param6:String = "left") : Label
      {
         var _loc7_:Label = new Label("",param1,param2);
         _loc7_.autoSize = param6;
         _loc7_.x = param3;
         _loc7_.y = param4;
         param5 && (_loc7_.width = param5);
         return _loc7_;
      }
      
      private function changeShiftRadioHandler(param1:MouseEvent) : void
      {
         this.selectedShiftIndex = RadioSprite(param1.currentTarget).index;
      }
      
      private function addMCEffect(param1:Slot) : void
      {
         var mc:MovieClip = null;
         var st:Slot = param1;
         mc = AssetManager.getMc("exchange.ExchangeItemMC");
         var point:Point = st.localToGlobal(new Point(0,0));
         mc.x = point.x + 25;
         mc.y = point.y + 20;
         mc.addEventListener("over",function over():void
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
            mc = null;
            clearAllTransferData();
         });
         Core.topView.addChild(mc);
      }
      
      private function updateCost(param1:TreasureItem = null) : void
      {
         var _loc4_:Template_Treasure = null;
         var _loc5_:Array = null;
         var _loc6_:* = undefined;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1)
         {
            _loc4_ = param1.template as Template_Treasure;
            _loc5_ = [];
            for(_loc6_ in param1.seal)
            {
               _loc5_.push(_loc6_);
            }
            _loc2_ = int(TreasureSmithManager.getSmithCostByGold(param1,_loc5_,1)[0]);
            _loc3_ = int(TreasureSmithManager.getSmithCostByGold(param1,_loc5_,1)[1]);
         }
         this._costEnergyLabel.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.40"),_loc2_);
         this._costBellyLabel.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.38"),_loc3_);
      }
      
      private function dropLeftShiftHandler(param1:Event) : void
      {
         var _loc2_:TreasureItem = this._rightItemMc.itemIcon.dropItem as TreasureItem;
         var _loc3_:TreasureItem = this._leftItemMc.itemIcon.dropItem as TreasureItem;
         var _loc4_:TreasureItem = this._leftItemMc.itemIcon.item as TreasureItem;
         if(Boolean(_loc2_) && _loc3_.quality > _loc2_.quality)
         {
            this._leftItemMc.itemIcon.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.47"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(Boolean(_loc3_) && _loc3_.sealNum == 0)
         {
            this._leftItemMc.itemIcon.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.48"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.updateCost(_loc3_);
         this.dealDropItem(this._leftItemMc.itemIcon,this._rightItemMc.itemIcon,_loc4_);
      }
      
      private function dropRightShiftedHandler(param1:Event) : void
      {
         var _loc2_:TreasureItem = this._rightItemMc.itemIcon.dropItem as TreasureItem;
         var _loc3_:TreasureItem = this._leftItemMc.itemIcon.dropItem as TreasureItem;
         var _loc4_:TreasureItem = this._rightItemMc.itemIcon.item as TreasureItem;
         if(Boolean(_loc3_) && _loc3_.quality > _loc2_.quality)
         {
            this._rightItemMc.itemIcon.dropItem = _loc4_ ? _loc4_ : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.47"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.dealDropItem(this._rightItemMc.itemIcon,this._leftItemMc.itemIcon,_loc4_);
      }
      
      private function dealDropItem(param1:ItemIcon, param2:ItemIcon, param3:TreasureItem) : void
      {
         var _loc4_:TreasureItem = null;
         if(param1.dropItem == null)
         {
            return;
         }
         if(param1.dropItem == param2.dropItem)
         {
            param2.dropItem = null;
            if(param2 == this._leftItemMc.itemIcon)
            {
               this._leftItemMc.clearTransferData();
            }
            else
            {
               this._rightItemMc.clearTransferData();
            }
         }
         if(Boolean(param2.dropItem) && Template_Treasure(param1.dropItem.template).type != Template_Treasure(param2.dropItem.template).type)
         {
            param1.dropItem = param3 ? param3 : null;
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.49"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1 == this._leftItemMc.itemIcon)
         {
            this._leftItemMc.setTransferItemData(TreasureItem(param1.dropItem));
         }
         else
         {
            this._rightItemMc.setTransferItemData(TreasureItem(param1.dropItem));
         }
         this._trasnferBtn.enabled = param2.dropItem != null;
         if(Boolean(param1.dropItem) && Boolean(param2.dropItem))
         {
            param3 = this._leftItemMc.itemIcon.dropItem as TreasureItem;
            _loc4_ = this._rightItemMc.itemIcon.dropItem as TreasureItem;
            this._rightItemMc.setTransferPropertyData(param3,_loc4_);
         }
      }
      
      private function resetTransferBtnHandler(param1:Event) : void
      {
         this._trasnferBtn.enabled = false;
         if(param1.target == this._leftItemMc)
         {
            this.updateCost();
         }
      }
      
      public function updateTransferInfo() : void
      {
         var _loc1_:TreasureItem = this._leftItemMc.itemIcon.dropItem as TreasureItem;
         var _loc2_:TreasureItem = this._rightItemMc.itemIcon.dropItem as TreasureItem;
         _loc1_ && this._leftItemMc.setTransferItemData(_loc1_);
         _loc2_ && this._rightItemMc.setTransferItemData(_loc2_);
         _loc2_ && this._rightItemMc.setTransferPropertyData();
         this._trasnferBtn.enabled = false;
      }
      
      public function setFreeCost(param1:int) : void
      {
         this._radioFreeShift.enabled = param1 != 0;
         if(param1 == 0)
         {
            this._radioFreeShift.filters = [FilterLib.enbaleFilter];
            this._radioGoldShift.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         else
         {
            this._radioFreeShift.filters = [];
            this._radioFreeShift.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         this._freeShiftTxt.htmlText = StringUtil.substitute(Globalization.getString("blackSmith.30"),param1);
      }
      
      public function setTransferCost(param1:int) : void
      {
         var _loc2_:Array = VIPManager.instance.getVIPDataByVIP(param1).getTreasureSealTransferCost();
         var _loc3_:int = int(_loc2_[1]);
         this._goldShiftTxt.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.37"),_loc3_);
         var _loc4_:int = int(_loc2_[2]);
         var _loc5_:String = MessageReceive.getItemColorName(_loc4_);
         var _loc6_:int = int(MainData.getInstance().bagData.userBag.numItems(_loc4_));
         this._itemShiftTxt.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.53"),_loc5_,_loc6_,1);
         this.updateCost();
      }
      
      public function showEffect() : void
      {
         this.addMCEffect(this._leftItemMc.itemIcon);
         this.addMCEffect(this._rightItemMc.itemIcon);
      }
      
      public function clearAllTransferData() : void
      {
         this._leftItemMc.clearTransferData();
         this._rightItemMc.clearTransferData();
         this._trasnferBtn.enabled = false;
      }
   }
}

