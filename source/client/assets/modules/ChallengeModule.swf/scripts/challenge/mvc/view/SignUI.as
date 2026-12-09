package challenge.mvc.view
{
   import challenge.mvc.view.ui.Placeholder;
   import challenge.mvc.view.utils.TextStyle;
   import challenge.mvc.view.utils.TextureName;
   import com.greensock.plugins.FramePlugin;
   import com.greensock.plugins.TweenPlugin;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SignUI extends UISprite
   {
      
      public const BTN_CHALLENGE:String = "btnChallenge";
      
      public const BTN_SIGN_UP:String = "btnSignUp";
      
      private var _groupIcon:UISkin;
      
      private var _placeholderBox:Vector.<Sprite>;
      
      private var _userInfo:Sprite;
      
      private var _btnGlow:UISkin;
      
      public function SignUI()
      {
         super();
         TweenPlugin.activate([FramePlugin]);
         this._btnGlow = UIManager.getUISkin(TextureName.BTN_ARENA_GLOW);
         var _loc1_:UISkin = addChild(UIManager.getUISkin(TextureName.ARENA_NEUTRAL_TITLE)) as UISkin;
         _loc1_.x = 398;
         _loc1_.y = 25;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.ARENA_CAMP_TITLE)) as UISkin;
         _loc2_.x = 1046;
         _loc2_.y = 26;
         this._initPlaceholder();
      }
      
      public function setGroupIcon(param1:int) : void
      {
         switch(param1)
         {
            case 1:
               this._groupIcon = addChild(UIManager.getUISkin(TextureName.GROUP_WEST)) as UISkin;
               break;
            case 2:
               this._groupIcon = addChild(UIManager.getUISkin(TextureName.GROUP_SOUTH)) as UISkin;
               break;
            case 3:
               this._groupIcon = addChild(UIManager.getUISkin(TextureName.GROUP_NORTH)) as UISkin;
         }
         if(param1)
         {
            this._groupIcon.x = 1009;
            this._groupIcon.y = 24;
         }
      }
      
      private function _initPlaceholder() : void
      {
         var _loc1_:UISkin = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Placeholder = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this._placeholderBox = new Vector.<Sprite>(2,true);
         this._userInfo = new Sprite();
         this._userInfo.addChild(UIManager.getUISkin(TextureName.ARENA_USER_BG));
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _loc1_ = addChild(UIManager.getUISkin(TextureName.ARENA_CARD_BG)) as UISkin;
            _loc2_ = _loc5_ ? 953 : 344;
            _loc1_.x = _loc2_;
            _loc1_.y = 50;
            this._placeholderBox[_loc5_] = addChild(new Sprite()) as Sprite;
            _loc3_ = _loc5_ ? 966 : 356;
            this._placeholderBox[_loc5_].x = _loc3_;
            this._placeholderBox[_loc5_].y = 74;
            _loc6_ = 0;
            while(_loc6_ < 8)
            {
               _loc4_ = this._placeholderBox[_loc5_].addChild(new Placeholder()) as Placeholder;
               _loc4_.x = _loc6_ % 2 * (20 + _loc4_.width);
               _loc4_.y = (_loc6_ >> 1) * (4 + _loc4_.height);
               _loc6_++;
            }
            _loc5_++;
         }
      }
      
      public function freshenALLPlaceholder(param1:Array, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         _loc4_ = 1;
         while(_loc4_ > -1)
         {
            _loc5_ = 7;
            while(_loc5_ > -1)
            {
               _loc3_ = int(param1[_loc4_][_loc5_].uid);
               this.freshenPlaceholder(_loc4_,_loc5_,_loc3_,param2);
               _loc5_--;
            }
            _loc4_--;
         }
      }
      
      public function freshenPlaceholder(param1:int, param2:int, param3:int, param4:int, param5:Object = null) : void
      {
         var _loc6_:Placeholder = this._placeholderBox[param1].getChildAt(param2) as Placeholder;
         if(Boolean(this._userInfo.parent) && this._userInfo.parent == _loc6_)
         {
            _loc6_.removeChild(this._userInfo);
         }
         _loc6_.entryBTN.visible = false;
         _loc6_.challengeBTN.visible = false;
         if(param3)
         {
            if(param3 == param4)
            {
               _loc6_.addChild(this._userInfo);
            }
            else
            {
               _loc6_.challengeBTN.visible = true;
               _loc6_.challengeBTN.name = this.BTN_CHALLENGE + TextStyle.CHAR_UNDERLINE + param1 + TextStyle.CHAR_UNDERLINE + param2;
            }
            if((param5 == null || param5.uid != param4) && Boolean(stage))
            {
               _loc6_.playTurnCard(stage.frameRate);
            }
         }
         else
         {
            _loc6_.entryBTN.visible = true;
            _loc6_.entryBTN.name = this.BTN_SIGN_UP + TextStyle.CHAR_UNDERLINE + param1 + TextStyle.CHAR_UNDERLINE + param2;
         }
      }
      
      public function setBTNGlow(param1:Sprite) : void
      {
         param1.addChild(this._btnGlow);
      }
      
      public function removeBTNGlow() : void
      {
         if(this._btnGlow.parent)
         {
            this._btnGlow.parent.removeChild(this._btnGlow);
         }
      }
      
      public function setIconName(param1:String) : void
      {
         var _loc2_:Sprite = this._userInfo.addChild(new Sprite()) as Sprite;
         var _loc3_:UISkin = _loc2_.addChild(UIManager.getUISkin(TextureName.ARENA_USER_ICON_BG)) as UISkin;
         _loc3_.setSize(50,50);
         var _loc4_:Icon = _loc2_.addChild(new Icon()) as Icon;
         _loc2_.x = 32;
         _loc2_.y = 32;
         _loc4_.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(MainData.getInstance().groupData.roleModle.htid)));
         var _loc5_:Label = this._userInfo.addChild(new Label(param1,TextFormatLib.format_0xffb932_12px_center)) as Label;
         _loc5_.x = 8;
         _loc5_.y = 93;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         _loc5_.width = 100;
      }
      
      public function kill() : void
      {
         if(this._groupIcon)
         {
            removeChild(this._groupIcon);
            this._groupIcon = null;
         }
      }
      
      public function get userInfo() : Sprite
      {
         return this._userInfo;
      }
      
      public function get placeholderBox() : Vector.<Sprite>
      {
         return this._placeholderBox;
      }
   }
}

