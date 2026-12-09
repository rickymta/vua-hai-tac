package townteamfight.view
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import townteamfight.utils.GL;
   import townteamfight.utils.Texture;
   
   public class UserCardsComp extends UISprite
   {
      
      public static const BTN_START_CARD_TURN:String = "btnStartCardTurn";
      
      public static const BTN_SHUFFLE_CARD_TURN:String = "btnShuffleCardTurn";
      
      private var _uid:int;
      
      private var _cards:Vector.<CardComp>;
      
      private var _btnStartCardTurn:Button;
      
      private var _btnShuffleCardTurn:Button;
      
      public function UserCardsComp(param1:int, param2:String, param3:String, param4:Boolean, param5:Array = null, param6:int = 5)
      {
         var iconBox:Sprite;
         var iconBGD:UISkin;
         var iconBGB:UISkin;
         var i:int;
         var iconBGC:UISkin = null;
         var userIcon:Icon = null;
         var iconBGA:UISkin = null;
         var userName:Label = null;
         var a:String = null;
         var b:String = null;
         var c:String = null;
         var format:TextFormat = null;
         var cardX:int = 0;
         var cardSpace:int = 0;
         var uid:int = param1;
         var uname:String = param2;
         var icon:String = param3;
         var btn:Boolean = param4;
         var cardRewards:Array = param5;
         var cardNum:int = param6;
         super();
         this._uid = uid;
         iconBox = addChild(new Sprite()) as Sprite;
         iconBGD = iconBox.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_ICON_BG_D)) as UISkin;
         iconBGD.visible = btn;
         iconBGC = iconBox.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_ICON_BG_C)) as UISkin;
         iconBGC.x = 20;
         iconBGC.y = 12;
         userIcon = iconBox.addChild(new Icon()) as Icon;
         userIcon.setData(icon,function():void
         {
            userIcon.x = iconBGC.x + (iconBGC.width >> 1) - (userIcon.width >> 1);
            userIcon.y = iconBGC.y + (iconBGC.height >> 1) - (userIcon.height >> 1);
         });
         userIcon.x = iconBGC.x + (iconBGC.width >> 1) - (userIcon.width >> 1);
         userIcon.y = iconBGC.y + (iconBGC.height >> 1) - (userIcon.height >> 1);
         iconBGB = iconBox.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_ICON_BG_B)) as UISkin;
         iconBGB.x = 6;
         iconBGB.y = 6;
         if(btn)
         {
            iconBox.y = 40;
            iconBGA = iconBox.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_ICON_BG_A_BIG)) as UISkin;
            userName = iconBox.addChild(new Label(uname,TextFormatLib.format_0xFFB932_14px_center)) as Label;
            userName.autoSize = TextFieldAutoSize.CENTER;
            iconBGA.x = userName.x = 6;
            iconBGA.y = userName.y = 80;
            userName.width = iconBGA.width;
            a = Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_BIG_A;
            b = Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_BIG_B;
            c = Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_BIG_B_GET;
            format = TextFormatLib.format_0xFFB932_14px;
            cardX = iconBox.width + 30;
            cardSpace = 4;
            this._btnStartCardTurn = addChild(new Button(GL.START_CARD_TURN,null,90)) as Button;
            this._btnStartCardTurn.name = BTN_START_CARD_TURN;
            this._btnShuffleCardTurn = addChild(new Button(GL.SHUFFLE_CARD_TURN,null,90)) as Button;
            this._btnShuffleCardTurn.name = BTN_SHUFFLE_CARD_TURN;
         }
         else
         {
            iconBox.y = 20;
            iconBGA = iconBox.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_ICON_BG_A)) as UISkin;
            userName = iconBox.addChild(new Label(uname,TextFormatLib.format_0xffb932_12px_center)) as Label;
            userName.autoSize = TextFieldAutoSize.CENTER;
            iconBGA.x = userName.x = 12;
            iconBGA.y = userName.y = 80;
            userName.width = iconBGA.width;
            a = Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_SMALL_A;
            b = Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_SMALL_B;
            c = Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_SMALL_B_GET;
            format = TextFormatLib.format_0xffb932_12px;
            cardX = iconBox.width + 15;
            cardSpace = 10;
         }
         this._cards = new Vector.<CardComp>(cardNum,true);
         i = 0;
         while(i < cardNum)
         {
            this._cards[i] = addChild(new CardComp(a,b,c,format,btn,i + 1,this._uid)) as CardComp;
            this._cards[i].x = cardX + i * (this._cards[i].width + cardSpace);
            if(cardRewards)
            {
               this._cards[i].setData(cardRewards[i][0],cardRewards[i][1],cardRewards[i][3],cardRewards[i][4],false,false);
            }
            i++;
         }
         if(this._btnStartCardTurn)
         {
            this._btnStartCardTurn.x = (width >> 1) - 20;
            this._btnShuffleCardTurn.x = this._btnStartCardTurn.x + this._btnStartCardTurn.width + 10;
            this._btnStartCardTurn.y = this._btnShuffleCardTurn.y = this._cards[2].btnReceive.y;
         }
      }
      
      public function btnStartCardTurnState(param1:int) : void
      {
         if(param1)
         {
            this._btnShuffleCardTurn.setToolTip(StringUtil.substitute(GL.SHUFFLE_CARD_TURN_TIP,param1));
         }
         else
         {
            this._btnShuffleCardTurn.unSetToolTip();
            this._btnShuffleCardTurn.enabled = false;
         }
      }
      
      public function shuffleCardTurn(param1:Array) : void
      {
         this._shuffleCardTurnAnimation(param1,false);
      }
      
      public function startCardTurn() : void
      {
         this._btnStartCardTurn.visible = false;
         this._btnShuffleCardTurn.visible = false;
         this._shuffleCardTurnAnimation();
      }
      
      private function _shuffleCardTurnAnimation(param1:Array = null, param2:Boolean = true) : void
      {
         var oldx0:Number;
         var oldx1:Number;
         var oldx3:Number;
         var oldx4:Number;
         var cardRewards:Array = param1;
         var btnDraw:Boolean = param2;
         var i:int = this._cards.length - 1;
         while(i > -1)
         {
            this._cards[i].reset(btnDraw);
            i--;
         }
         oldx0 = Number(this._cards[0].x);
         oldx1 = Number(this._cards[1].x);
         oldx3 = Number(this._cards[3].x);
         oldx4 = Number(this._cards[4].x);
         TweenLite.to(this._cards[0],0.25,{"x":this._cards[2].x});
         TweenLite.to(this._cards[0],0.25,{
            "delay":0.3,
            "x":oldx0
         });
         TweenLite.to(this._cards[1],0.25,{"x":this._cards[2].x});
         TweenLite.to(this._cards[1],0.25,{
            "delay":0.3,
            "x":oldx1
         });
         TweenLite.to(this._cards[3],0.25,{"x":this._cards[2].x});
         TweenLite.to(this._cards[3],0.25,{
            "delay":0.3,
            "x":oldx3
         });
         TweenLite.to(this._cards[4],0.25,{"x":this._cards[2].x});
         TweenLite.to(this._cards[4],0.25,{
            "delay":0.3,
            "x":oldx4,
            "onComplete":function():void
            {
               var _loc1_:* = undefined;
               if(cardRewards)
               {
                  _loc1_ = _cards.length - 1;
                  while(_loc1_ > -1)
                  {
                     _cards[_loc1_].setData(cardRewards[_loc1_][0],cardRewards[_loc1_][1],cardRewards[_loc1_][3],cardRewards[_loc1_][4],false,false);
                     _loc1_--;
                  }
               }
               mouseChildren = true;
            }
         });
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function get cards() : Vector.<CardComp>
      {
         return this._cards;
      }
   }
}

