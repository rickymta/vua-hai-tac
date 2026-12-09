package christmas2013module.mvc.view.components
{
   import christmas2013module.mvc.view.utils.GL;
   import christmas2013module.mvc.view.utils.Texture;
   import flash.events.MouseEvent;
   import game.manager.MouseManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   
   public class GoodsComp extends PopUpWindow
   {
      
      public static const NAME:String = "christmas2013module.mvc.view.components.GoodsComp";
      
      private var _goods:UISprite;
      
      private var _paneBG:UISkin;
      
      private var _confirm:Button;
      
      private var _mouseState:String;
      
      private var _btnIndex:int;
      
      public function GoodsComp(param1:Vector.<Vector.<String>>, param2:int)
      {
         super();
         this._btnIndex = param2;
         this._mouseState = MouseManager.ins.getState();
         MouseManager.ins.setState(MouseManager.state_none);
         isLive = false;
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_PROMPT).bitmapData,-10);
         this._paneBG = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         this._paneBG.x = 6;
         this._paneBG.y = 30;
         this._goods = addChild(new UISprite()) as UISprite;
         this._goods.x = 20;
         this._goods.y = 45;
         this._setGoods(param1);
         this._paneBG.setSize(290,this._goods.height + 20);
         this._confirm = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         this._confirm.x = 104;
         this._confirm.y = this._paneBG.y + this._paneBG.height + 2;
         this._confirm.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(300,this._confirm.y + this._confirm.height + 10);
      }
      
      private function _setGoods(param1:Vector.<Vector.<String>>) : void
      {
         var _loc4_:Slot = null;
         var _loc5_:SlotTemplete = null;
         var _loc2_:String = "";
         var _loc3_:UIBox = new UIBox();
         _loc3_.lineMaxChildrenNumber = 5;
         _loc3_.rowSpace = 4;
         var _loc6_:int = int(param1.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = new Slot();
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = int(param1[_loc7_][0]);
            if(param1[_loc7_][1])
            {
               _loc5_.num = int(param1[_loc7_][1]);
            }
            _loc4_.setItem(_loc5_,false,false,false,false);
            _loc3_.addChild(_loc4_);
            if(_loc7_)
            {
               _loc2_ += "，" + param1[_loc7_][2];
            }
            else
            {
               _loc2_ += param1[_loc7_][2];
            }
            _loc7_++;
         }
         if(_loc6_ < _loc3_.lineMaxChildrenNumber)
         {
            _loc3_.x = 136 - (_loc3_.width >> 1);
         }
         var _loc8_:Label = this._goods.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc8_.x = 0;
         _loc8_.y = 0;
         _loc8_.wordWrap = true;
         _loc8_.width = 270;
         _loc8_.htmlText = "<p align=\'center\'>" + GL.GOODS_TIP + "</p>";
         var _loc9_:Number = 212;
         if(_loc3_.height < _loc9_)
         {
            _loc9_ = Number(_loc3_.height);
         }
         var _loc10_:ScrollPane = this._goods.addChild(new ScrollPane(268,_loc9_)) as ScrollPane;
         _loc10_.addToPane(_loc3_);
         _loc10_.x = 2;
         _loc10_.y = _loc8_.y + _loc8_.textHeight + 10;
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHRISTMAS2013_BTN_VISIBLE,[this._btnIndex,true]);
         MouseManager.ins.setState(this._mouseState);
         super.close();
      }
   }
}

