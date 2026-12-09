package townteamfight.view
{
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import townteamfight.mediator.CardTurnMediator;
   import townteamfight.utils.GL;
   import townteamfight.utils.Texture;
   
   public class CardTurnComp extends UISprite
   {
      
      public static const BTN_EXIT:String = "btnExitCardTurnComp";
      
      private var _facade:AppFacade;
      
      private var _userCardComps:Vector.<UserCardsComp>;
      
      private var _exitCopy:Button;
      
      private var _titlePreview:Label;
      
      private var _titleTurn:UISkin;
      
      private var _titleTip:Label;
      
      public function CardTurnComp()
      {
         super();
         var _loc1_:Sprite = addChild(new Sprite()) as Sprite;
         _loc1_.graphics.beginFill(0,0.8);
         _loc1_.graphics.drawRect(0,0,Core.baseStgW,Core.baseStgH);
         var _loc2_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc3_:UISkin = _loc2_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_BG)) as UISkin;
         _loc3_.setSize(498,45);
         this._titleTurn = _loc2_.addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_TITLE)) as UISkin;
         this._titleTurn.x = (_loc3_.width >> 1) + 18;
         this._titleTurn.y = 8;
         this._titleTurn.visible = false;
         this._titlePreview = _loc2_.addChild(new Label(GL.CARD_REWARD_PREVIEW_TITLE,TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF])) as Label;
         this._titlePreview.x = this._titleTurn.x;
         this._titlePreview.y = 8;
         _loc2_.x = (Core.stgW >> 1) - (_loc2_.width >> 1);
         _loc2_.y = 16;
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_BG)) as UISkin;
         _loc4_.x = 234;
         _loc4_.y = 65;
         _loc4_.setSize(1011,248);
         var _loc5_:UISkin = addChild(UIManager.getUISkin(Texture.TOWN_TEAM_MODULE_UI_CARD_TURN_BG)) as UISkin;
         _loc5_.x = 340;
         _loc5_.y = 316;
         _loc5_.setSize(905,309);
         this._titleTip = addChild(new Label(GL.TITLE_TIP,TextFormatLib.format_0xE0FFFE_16px,[FilterLib.GLOW_RED_STRONG])) as Label;
         this._titleTip.x = 336;
         this._titleTip.y = 58;
         this._titleTip.visible = false;
         this._exitCopy = addChild(new Button(GL.EXIT_COPY)) as Button;
         this._exitCopy.name = BTN_EXIT;
         this.layout();
         this._facade = AppFacade.instance;
         this._facade.registerMediator(new CardTurnMediator(this));
      }
      
      public function layout() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         this._exitCopy.x = (Core.stgW >> 1) - (this._exitCopy.width >> 1);
         this._exitCopy.y = Core.stgH - this._exitCopy.height - 4;
         if(this._userCardComps)
         {
            _loc1_ = int(this._userCardComps.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               if(_loc2_)
               {
                  this._userCardComps[_loc2_].x = this._userCardComps[0].x + 175;
               }
               else
               {
                  this._userCardComps[_loc2_].x = Core.stgW - this._userCardComps[_loc2_].width - 130;
               }
               _loc2_++;
            }
         }
      }
      
      public function initUserCardComps(param1:Array, param2:Array, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:Boolean = false;
         var _loc9_:int = 0;
         var _loc4_:int = int(param1.length);
         this._userCardComps = new Vector.<UserCardsComp>(_loc4_,true);
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc5_ = int(param1[_loc9_][0]);
            _loc6_ = param1[_loc9_][1];
            _loc7_ = param1[_loc9_][2];
            _loc8_ = Boolean(param1[_loc9_][3]);
            if(_loc9_)
            {
               this._userCardComps[_loc9_] = addChild(new UserCardsComp(_loc5_,_loc6_,_loc7_,_loc8_)) as UserCardsComp;
               this._userCardComps[_loc9_].x = this._userCardComps[0].x + 175;
               this._userCardComps[_loc9_].y = 323 + (_loc9_ - 1) * this._userCardComps[_loc9_].height;
            }
            else
            {
               this._userCardComps[_loc9_] = addChild(new UserCardsComp(_loc5_,_loc6_,_loc7_,_loc8_,param2)) as UserCardsComp;
               this._userCardComps[_loc9_].x = Core.stgW - this._userCardComps[_loc9_].width - 130;
               this._userCardComps[_loc9_].y = 83;
               this._userCardComps[_loc9_].btnStartCardTurnState(param3);
            }
            _loc9_++;
         }
         this._exitCopy.enabled = false;
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:Vector.<Vector.<int>> = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Object = null;
         var _loc9_:String = null;
         var _loc10_:UserCardsComp = null;
         var _loc11_:* = 0;
         if(this._userCardComps)
         {
            _loc11_ = int(param1.length - 1);
            while(_loc11_ > -1)
            {
               _loc2_ = int(param1[_loc11_][0]);
               _loc8_ = param1[_loc11_][1];
               _loc10_ = this._findUserCardComp(_loc2_);
               for(_loc9_ in _loc8_)
               {
                  _loc3_ = int(_loc9_);
                  _loc4_ = _loc8_[_loc9_][0];
                  _loc5_ = _loc8_[_loc9_][1];
                  _loc6_ = Number(_loc8_[_loc9_][3]);
                  _loc7_ = Number(_loc8_[_loc9_][4]);
                  _loc10_.cards[_loc3_ - 1].setData(_loc4_,_loc5_,_loc6_,_loc7_,true,false);
               }
               _loc10_.mouseChildren = true;
               _loc11_--;
            }
         }
      }
      
      public function reward(param1:int, param2:int, param3:Array) : void
      {
         var _loc4_:UserCardsComp = null;
         var _loc5_:CardComp = null;
         var _loc6_:Vector.<CardComp> = null;
         var _loc7_:* = 0;
         var _loc8_:* = 0;
         if(this._userCardComps)
         {
            _loc4_ = this._findUserCardComp(param1);
            _loc4_.mouseChildren = true;
            if(_loc4_.cards[param2 - 1].btnReceive)
            {
               _loc4_.cards[param2 - 1].btnReceive.visible = false;
               _loc4_.cards[param2 - 1].getTitle.visible = true;
            }
            if(param3 == null)
            {
               _loc4_.cards[param2 - 1].rewardBG.filters = [new GlowFilter(65514,1,8,8)];
            }
            else
            {
               _loc6_ = new Vector.<CardComp>();
               _loc7_ = int(_loc4_.cards.length - 1);
               while(_loc7_ > -1)
               {
                  _loc5_ = _loc4_.cards[_loc7_] as CardComp;
                  if(_loc5_.btnReceive)
                  {
                     _loc5_.btnReceive.visible = false;
                  }
                  if(_loc5_.drawBox.visible)
                  {
                     _loc6_[_loc6_.length] = _loc5_;
                  }
                  _loc7_--;
               }
               if(param3.length)
               {
                  _loc8_ = int(_loc6_.length - 1);
                  while(_loc8_ > -1)
                  {
                     _loc6_[_loc8_].setData(param3[_loc8_][0],param3[_loc8_][1],param3[_loc8_][3],param3[_loc8_][4],false,false);
                     _loc8_--;
                  }
               }
            }
         }
      }
      
      private function _findUserCardComp(param1:int) : UserCardsComp
      {
         var _loc2_:* = int(this._userCardComps.length - 1);
         while(_loc2_ > -1)
         {
            if(this._userCardComps[_loc2_].uid == param1)
            {
               return this._userCardComps[_loc2_];
            }
            _loc2_--;
         }
         return null;
      }
      
      public function switchTitle() : void
      {
         this._titleTurn.visible = true;
         this._titlePreview.visible = false;
         this._titleTip.visible = true;
      }
      
      override public function dispose() : void
      {
         this._facade.removeMediator(CardTurnMediator.NAME);
         super.dispose();
      }
      
      public function get exitCopy() : Button
      {
         return this._exitCopy;
      }
      
      public function get userCardComps() : Vector.<UserCardsComp>
      {
         return this._userCardComps;
      }
   }
}

