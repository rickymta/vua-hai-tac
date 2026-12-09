package digtreasuremodule.mvc.view.components
{
   import digtreasuremodule.mvc.view.utils.GL;
   import digtreasuremodule.mvc.view.utils.TextureName;
   import flash.events.MouseEvent;

   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;

   // VHT patch (docs/dig-result-list): the original window grew with a comma-joined text of every
   // item, so after a big batch dig it ran off the screen (close/confirm buttons unreachable) and its
   // scale-9 backgrounds were redrawn as BitmapData as tall as the text. Now the window has a fixed
   // size and the items are listed one per row (icon + coloured "name x count") in a ScrollPane.
   public class GoodsComp extends PopUpWindow
   {

      public static const NAME:String = "digtreasuremodule.mvc.view.components.GoodsComp";

      private static const WIN_W:int = 340;

      private static const LIST_W:int = 312;

      private static const LIST_H:int = 252;

      private static const ROW_H:int = 34;

      private static const ICON_SCALE:Number = 0.625;

      private var _paneBG:UISkin;

      private var _tip:Label;

      private var _list:ScrollPane;

      private var _confirm:Button;
      
      private var _winH:int = 380;

      public function GoodsComp(param1:Vector.<Vector.<String>>)
      {
         super(WIN_W,380);
         isLive = true;
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE_PROMPT).bitmapData,-10);
         this._paneBG = addChild(UIManager.getUISkin(TextureName.PANE_BG_LIGHT)) as UISkin;
         this._paneBG.x = 6;
         this._paneBG.y = 30;
         this._paneBG.setSize(WIN_W - 12,LIST_H + 44);
         this._tip = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._tip.x = 16;
         this._tip.y = 38;
         this._confirm = addChild(new Button(Globalization.getString(GL.CONFIRM),null,80,UIManager.getMultiUISkin(TextureName.BTN_NORMAL))) as Button;
         this._confirm.x = (WIN_W - 80) >> 1;
         this._confirm.y = this._paneBG.y + LIST_H + 44 + 4;
         this._confirm.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this._winH = this._confirm.y + this._confirm.height + 10;
         setSize(WIN_W,this._winH);
         this._setGoods(param1);
      }

      private function _setGoods(param1:Vector.<Vector.<String>>) : void
      {
         var _loc2_:int = 0;
         var _loc3_:UISprite = null;
         var _loc4_:Slot = null;
         var _loc5_:SlotTemplete = null;
         var _loc6_:Label = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:UISprite = null;
         if(this._list)
         {
            if(this._list.parent)
            {
               this._list.parent.removeChild(this._list);
            }
            this._list.dispose();
            this._list = null;
         }
         _loc9_ = param1 ? int(param1.length) : 0;
         this._tip.htmlText = Globalization.getString(GL.GOODS_TIP);
         this._list = addChild(new ScrollPane(LIST_W,LIST_H)) as ScrollPane;
         this._list.x = 14;
         this._list.y = 64;
         _loc10_ = new UISprite();
         _loc2_ = 0;
         while(_loc2_ < _loc9_)
         {
            _loc3_ = new UISprite();
            _loc3_.y = _loc2_ * ROW_H;
            _loc3_.graphics.beginFill(0,0);
            _loc3_.graphics.drawRect(0,0,LIST_W - 16,ROW_H);
            _loc3_.graphics.endFill();
            _loc4_ = new Slot();
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = int(param1[_loc2_][0]);
            _loc4_.setItem(_loc5_,false,false,false,false);
            _loc4_.scaleX = _loc4_.scaleY = ICON_SCALE;
            _loc4_.x = 2;
            _loc4_.y = 2;
            _loc3_.addChild(_loc4_);
            _loc7_ = String(param1[_loc2_][2]);
            _loc8_ = _loc7_.lastIndexOf("*");
            if(_loc8_ >= 0)
            {
               _loc7_ = _loc7_.substr(0,_loc8_) + " × " + _loc7_.substr(_loc8_ + 1);
            }
            _loc6_ = new Label("",TextFormatLib.format_0xFFED89_12px,null,false);
            _loc6_.mouseEnabled = false;
            _loc6_.wordWrap = false;
            _loc6_.width = LIST_W - 60;
            _loc6_.height = 20;
            _loc6_.htmlText = _loc7_;
            _loc6_.x = 40;
            _loc6_.y = 8;
            _loc3_.addChild(_loc6_);
            _loc10_.addChild(_loc3_);
            _loc2_++;
         }
         this._list.addToPane(_loc10_);
      }

      public function updateData(param1:Vector.<Vector.<String>>) : void
      {
         this._setGoods(param1);
      }

      // PopUpCenter centres a window by width/height. Ruffle counts the scrolled-away rows of the
      // ScrollPane in those bounds, which pushed the window above the top of the stage: use the
      // fixed window size instead.
      override public function get posWidth() : Number
      {
         return WIN_W;
      }

      override public function get posHeight() : Number
      {
         return this._winH;
      }

      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
   }
}
