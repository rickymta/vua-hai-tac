package luckylotterymodule.mvc.view.components
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import luckylotterymodule.mvc.view.utils.GL;
   import luckylotterymodule.mvc.view.utils.Texture;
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
   
   public class RewardsComp extends PopUpWindow
   {
      
      public static const NAME:String = "luckylotterymodule.mvc.view.components.RewardsComp";
      
      private var _goods:UISprite;
      
      private var _paneBG:UISkin;
      
      private var _confirm:Button;
      
      public function RewardsComp()
      {
         super();
         isLive = false;
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_PROMPT).bitmapData,-10);
         this._paneBG = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         this._paneBG.x = 6;
         this._paneBG.y = 30;
         this._goods = addChild(new UISprite()) as UISprite;
         this._goods.x = 20;
         this._goods.y = 45;
         this._confirm = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         this._confirm.x = 116;
         this._confirm.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      public function setData(param1:String, param2:Vector.<Vector.<int>>) : void
      {
         var _loc5_:Slot = null;
         var _loc6_:SlotTemplete = null;
         while(this._goods.numChildren)
         {
            this._goods.removeChildAt(0);
         }
         var _loc3_:Label = this._goods.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc3_.wordWrap = true;
         _loc3_.htmlText = param1;
         _loc3_.width = 270;
         var _loc4_:UIBox = new UIBox();
         _loc4_.lineMaxChildrenNumber = 5;
         _loc4_.rowSpace = 4;
         var _loc7_:int = int(param2.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc5_ = new Slot();
            _loc6_ = new SlotTemplete();
            _loc6_.tempID = param2[_loc8_][0];
            if(param2[_loc8_][1])
            {
               _loc6_.num = param2[_loc8_][1];
            }
            _loc5_.setItem(_loc6_,false,false,false,false);
            _loc4_.addChild(_loc5_);
            _loc8_++;
         }
         if(_loc7_ < _loc4_.lineMaxChildrenNumber)
         {
            _loc4_.x = 136 - (_loc4_.width >> 1);
         }
         var _loc9_:Number = 212;
         if(_loc4_.height < _loc9_)
         {
            _loc9_ = Number(_loc4_.height);
         }
         var _loc10_:ScrollPane = this._goods.addChild(new ScrollPane(268,_loc9_)) as ScrollPane;
         _loc10_.addToPane(_loc4_);
         _loc10_.x = 2;
         _loc10_.y = _loc3_.y + _loc3_.textHeight + 10;
         this._paneBG.setSize(290,this._goods.height + 20);
         this._confirm.y = this._paneBG.y + this._paneBG.height + 2;
         setSize(300,this._confirm.y + this._confirm.height + 10);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         this.setData((param1 as Array)[0],(param1 as Array)[1]);
      }
      
      override public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.LUCKY_LOTTERY_REWARDS_CLOSE);
         super.close();
      }
   }
}

