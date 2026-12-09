package ordeal.mvc.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import ordeal.mvc.data.LevelInfo;
   import util.Globalization;
   
   public class PrizeContent extends UISprite
   {
      
      public var prizeSlot:Slot;
      
      public var prizeIcon:Icon;
      
      private var _itemSp:Sprite;
      
      private var _itemNum_txt:Label;
      
      private var selectbg:UISkin;
      
      public function PrizeContent()
      {
         super();
         this.prizeSlot = new Slot();
         this.prizeIcon = new Icon();
         this._itemSp = new Sprite();
         this.prizeIcon.addChildAt(this._itemSp,0);
         this.prizeSlot.x = 13;
         this.addChild(this.prizeSlot);
         this.prizeIcon.addChildAt(UIManager.getUISkin("slot_bg"),0);
         this.prizeIcon.x = 13;
         this.addChild(this.prizeIcon);
         this.prizeSlot.visible = this.prizeIcon.visible = false;
         this._itemNum_txt = new Label("");
         this.selectbg = UIManager.getUISkin("slot_select");
         this.selectbg.setSize(54,54);
         this.selectbg.smoothing = true;
         this.prizeIcon.addChild(this.selectbg);
         this.selectbg.visible = false;
         this.selectbg.x = this.selectbg.y = -2;
         this.prizeIcon.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHandler);
         this.prizeIcon.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHandler);
      }
      
      protected function onRollOverHandler(param1:MouseEvent) : void
      {
         this.selectbg.visible = true;
      }
      
      protected function onRollOutHandler(param1:MouseEvent) : void
      {
         this.selectbg.visible = false;
      }
      
      public function setItem(param1:Object) : void
      {
         var _loc5_:SlotTemplete = null;
         var _loc2_:uint = uint(param1.itemId);
         var _loc3_:uint = uint(param1.num);
         var _loc4_:UISkin = UIManager.getUISkin("sunGold");
         _loc4_.smoothing = true;
         this._itemSp.addChildAt(_loc4_,0);
         this._itemNum_txt.autoSize = "right";
         this._itemNum_txt.x = 0;
         this._itemNum_txt.y = 30;
         this._itemNum_txt.width = 50;
         this._itemNum_txt.mouseEnabled = false;
         if(_loc2_ == LevelInfo.BELLYFLAG)
         {
            this.prizeIcon.visible = true;
            this.prizeIcon.setData(UIManager.getUISkin("icon_bellyNum").bitmapData);
            this.prizeIcon.setToolTip(StringUtil.substitute(Globalization.getString("pertnerOrdeal.10"),_loc3_),UISprite.RIGHT_MIDDLE);
            this._itemNum_txt.text = this.getNumStr(_loc3_);
            this.prizeIcon.addChild(this._itemNum_txt);
         }
         else if(_loc2_ == LevelInfo.TRIALFLAG)
         {
            this.prizeIcon.visible = true;
            this.prizeIcon.setData(UIManager.getUISkin("icon_trialNum").bitmapData);
            this.prizeIcon.setToolTip(StringUtil.substitute(Globalization.getString("pertnerOrdeal.11"),_loc3_),UISprite.RIGHT_MIDDLE);
            this._itemNum_txt.text = this.getNumStr(_loc3_);
            this.prizeIcon.addChild(this._itemNum_txt);
         }
         else
         {
            this.prizeSlot.visible = true;
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc2_;
            _loc5_.num = _loc3_;
            this.prizeSlot.setItem(_loc5_);
         }
      }
      
      private function getNumStr(param1:int) : String
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         if(param1 >= 10000)
         {
            _loc3_ = int(param1 / 1000) / 10;
            _loc2_ = StringUtil.substitute(Globalization.getString("user.36"),_loc3_);
         }
         else
         {
            _loc2_ = String(param1);
         }
         return _loc2_;
      }
   }
}

