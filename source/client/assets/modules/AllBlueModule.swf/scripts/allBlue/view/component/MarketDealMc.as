package allBlue.view.component
{
   import allBlue.dataManager.MarketManager;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.items.ItemManager;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   
   public class MarketDealMc extends UISprite
   {
      
      public var getItemTempId:int;
      
      private var _getSlot:Slot;
      
      private var _getNumLabel:Label;
      
      private var _dealInfoContainer:Sprite;
      
      private var _dealNeedSlot:Slot;
      
      private var _dealNeedNum:Label;
      
      private var _statusImg:UISkin;
      
      public var dealBtn:Button;
      
      public function MarketDealMc()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.setSize(184,124);
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("parentProgress");
         _loc2_.x = _loc1_.width - _loc2_.width >> 1;
         _loc2_.y = 2;
         this.addChild(_loc2_);
         this._getSlot = new Slot();
         this._getSlot.x = _loc1_.width - this._getSlot.width >> 1;
         this._getSlot.y = _loc2_.y + _loc2_.height;
         this.addChild(this._getSlot);
         this._getNumLabel = new Label("",TextFormatLib.format_verdana_0xff0000_12px);
         this._getNumLabel.autoSize = TextFieldAutoSize.RIGHT;
         this._getNumLabel.x = this._getSlot.x;
         this._getNumLabel.y = this._getSlot.y + this._getSlot.height - 20;
         this._getNumLabel.width = this._getSlot.width;
         this._getSlot.mouseEnabled = false;
         this.addChild(this._getNumLabel);
         this._dealInfoContainer = new Sprite();
         this._dealInfoContainer.x = _loc1_.width - 180 >> 1;
         this._dealInfoContainer.y = this._getSlot.y + this._getSlot.height + 12;
         this.addChild(this._dealInfoContainer);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc3_.setSize(180,42);
         this._dealInfoContainer.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("master");
         _loc4_.y = 3;
         this._dealInfoContainer.addChild(_loc4_);
         this._dealNeedSlot = new Slot();
         this._dealNeedSlot.x = _loc4_.width;
         this._dealInfoContainer.addChild(this._dealNeedSlot);
         this._dealNeedNum = new Label("",TextFormatLib.format_verdana_0xff0000_12px);
         this._dealNeedNum.x = this._dealNeedSlot.x + this._dealNeedSlot.width;
         this._dealInfoContainer.addChild(this._dealNeedNum);
         this._statusImg = UIManager.getUISkin("receieved_small");
         this._statusImg.x = this._dealNeedSlot.x + this._dealNeedSlot.width;
         this._dealInfoContainer.addChild(this._statusImg);
         this.dealBtn = new Button("交易",null,70,UIManager.getMultiUISkin("button_big"));
         this.dealBtn.x = _loc1_.width - this.dealBtn.width >> 1;
         this.dealBtn.y = _loc1_.height + 6;
         this.addChild(this.dealBtn);
      }
      
      public function updateData(param1:int, param2:int) : void
      {
         this.getItemTempId = param1;
         this._getSlot.clearInfo();
         var _loc3_:SlotTemplete = new SlotTemplete();
         _loc3_.tempID = param1;
         this._getSlot.setItem(_loc3_);
         this._getNumLabel.text = MarketManager.instance.getDealNeedItemInfo(param1)[2];
         this._dealNeedSlot.clearInfo();
         var _loc4_:int = int(MarketManager.instance.getDealNeedItemInfo(param1)[0]);
         var _loc5_:SlotTemplete = new SlotTemplete();
         _loc5_.tempID = _loc4_;
         this._dealNeedSlot.setItem(_loc5_);
         var _loc6_:int = int(MarketManager.instance.getDealNeedItemInfo(param1)[1]);
         var _loc7_:int = int(ItemManager.getInstance().numItems(param1));
         if(_loc6_ <= _loc7_)
         {
            this._dealNeedNum.defaultTextFormat = TextFormatLib.format_0x00FF00_12px;
         }
         else
         {
            this._dealNeedNum.defaultTextFormat = TextFormatLib.format_verdana_0xff0000_12px;
         }
         this._dealNeedNum.text = StringUtil.substitute("{0}/{1}",_loc7_,_loc6_);
         this._statusImg.bitmapData = AssetManager.getImgData("master");
      }
   }
}

