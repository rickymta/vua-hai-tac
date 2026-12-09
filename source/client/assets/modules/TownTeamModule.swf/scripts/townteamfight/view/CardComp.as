package townteamfight.view
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import townteamfight.utils.GL;
   import util.ViewUtilities;
   
   public class CardComp extends UISprite
   {
      
      public static const BTN_DRAW:String = "btnDrawCardComp";
      
      public static const BTN_RECEIVE:String = "btnReceiveCardComp";
      
      private var _drawBox:Sprite;
      
      private var _reward:UISprite;
      
      private var _rewardBG:UISkin;
      
      private var _textReward:Label;
      
      private var _btnReceive:Button;
      
      private var _btnDraw:Button;
      
      private var _index:int;
      
      private var _uid:int;
      
      private var _format:TextFormat;
      
      private var _getTitle:UISkin;
      
      private var _goodsBox:UISprite;
      
      private var _belly:Number;
      
      private var _exp:Number;
      
      public function CardComp(param1:String, param2:String, param3:String, param4:TextFormat, param5:Boolean, param6:int, param7:int)
      {
         super();
         this._index = param6;
         this._uid = param7;
         this._format = param4;
         this._reward = addChild(new UISprite()) as UISprite;
         this._rewardBG = this._reward.addChild(UIManager.getUISkin(param2)) as UISkin;
         this._getTitle = this._reward.addChild(UIManager.getUISkin(param3)) as UISkin;
         this._getTitle.x = (this._rewardBG.width >> 1) - (this._getTitle.width >> 1);
         this._getTitle.y = this._rewardBG.height / 12;
         this._getTitle.visible = false;
         this._textReward = this._reward.addChild(new Label("",param4)) as Label;
         this._textReward.x = 0;
         this._textReward.y = 0;
         this._textReward.width = this._rewardBG.width;
         this._reward.visible = false;
         this._goodsBox = addChild(new UISprite()) as UISprite;
         if(param5)
         {
            this._drawBox = addChild(ViewUtilities.getSpriteBTN()) as Sprite;
            this._drawBox.name = BTN_DRAW;
            this._btnReceive = addChild(new Button(GL.RECEIVE)) as Button;
            this._btnReceive.x = (this._rewardBG.width >> 1) - (this._btnReceive.width >> 1);
            this._btnReceive.y = this._rewardBG.height + 2;
            this._btnReceive.visible = false;
            this._btnReceive.name = BTN_RECEIVE;
            this._btnDraw = addChild(new Button(GL.BTN_DRAW)) as Button;
            this._btnDraw.x = this._btnReceive.x;
            this._btnDraw.y = this._btnReceive.y;
            this._btnDraw.visible = false;
            this._btnDraw.name = BTN_DRAW;
         }
         else
         {
            this._drawBox = addChild(new Sprite()) as Sprite;
         }
         this._drawBox.addChild(UIManager.getUISkin(param1));
         this._drawBox.x = this._drawBox.y = 1;
      }
      
      public function setData(param1:String, param2:Vector.<Vector.<int>>, param3:Number, param4:Number, param5:Boolean, param6:Boolean) : void
      {
         var _loc7_:UIBox = null;
         var _loc8_:Slot = null;
         var _loc9_:SlotTemplete = null;
         var _loc10_:Label = null;
         var _loc11_:int = 0;
         var _loc12_:UISprite = null;
         var _loc13_:int = 0;
         this._belly = param3;
         this._exp = param4;
         this._reward.visible = true;
         this._drawBox.visible = false;
         this._textReward.text = param1;
         this._textReward.x = (this._rewardBG.width >> 1) - (this._textReward.width >> 1);
         if(param2)
         {
            _loc7_ = this._goodsBox.addChild(new UIBox()) as UIBox;
            _loc7_.lineMaxChildrenNumber = 3;
            _loc7_.rowSpace = 1;
            _loc11_ = int(param2.length);
            _loc13_ = 0;
            while(_loc13_ < _loc11_)
            {
               _loc12_ = _loc7_.addChild(new UISprite()) as UISprite;
               _loc8_ = _loc12_.addChild(new Slot()) as Slot;
               _loc9_ = new SlotTemplete();
               _loc9_.tempID = int(param2[_loc13_][0]);
               _loc8_.setItem(_loc9_,false,false,false,false);
               _loc10_ = _loc12_.addChild(new Label("x" + param2[_loc13_][1],this._format)) as Label;
               _loc10_.x = _loc8_.width - _loc10_.textWidth;
               _loc10_.y = _loc8_.height - _loc10_.textHeight;
               _loc13_++;
            }
            _loc7_.x = (this._rewardBG.width >> 1) - (_loc7_.width >> 1);
            _loc7_.y = this._rewardBG.height - _loc7_.height - this._rewardBG.height / 14;
         }
         if(this._btnReceive)
         {
            this._btnDraw.visible = param6;
            this._btnReceive.visible = param5;
            this._textReward.y = this._getTitle.y + this._getTitle.height;
         }
         else
         {
            this._textReward.y = this._getTitle.y + 20;
         }
      }
      
      public function reset(param1:Boolean = true) : void
      {
         this._drawBox.visible = true;
         if(param1)
         {
            this._btnDraw.visible = true;
            TweenLite.from(this._btnDraw,0.1,{
               "delay":0.4,
               "alpha":0
            });
         }
         this._reward.visible = false;
         this._textReward.text = "";
         while(this._goodsBox.numChildren)
         {
            this._goodsBox.removeChildAt(this._goodsBox.numChildren - 1);
         }
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function get btnReceive() : Button
      {
         return this._btnReceive;
      }
      
      public function get drawBox() : Sprite
      {
         return this._drawBox;
      }
      
      public function get getTitle() : UISkin
      {
         return this._getTitle;
      }
      
      public function get rewardBG() : UISkin
      {
         return this._rewardBG;
      }
      
      public function get belly() : Number
      {
         return this._belly;
      }
      
      public function get exp() : Number
      {
         return this._exp;
      }
   }
}

