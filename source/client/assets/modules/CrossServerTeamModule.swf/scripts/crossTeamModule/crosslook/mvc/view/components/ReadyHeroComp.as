package crossTeamModule.crosslook.mvc.view.components
{
   import crossTeamModule.utils.GL;
   import crossTeamModule.utils.Texture;
   import crossTeamModule.vo.MemberVO;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   
   public class ReadyHeroComp extends UISprite
   {
      
      private var _data:MemberVO;
      
      private var _slots:Vector.<ReadySlot>;
      
      private var _readyState:Label;
      
      public function ReadyHeroComp(param1:Object)
      {
         var _loc3_:UISkin = null;
         var _loc4_:Label = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc12_:UISkin = null;
         super();
         var _loc2_:Number = 160;
         _loc5_ = 80;
         _loc7_ = 100;
         _loc6_ = 2;
         _loc8_ = 30;
         _loc9_ = 20;
         this._readyState = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._readyState.x = 0;
         this._readyState.autoSize = TextFieldAutoSize.CENTER;
         this._readyState.width = _loc2_;
         _loc3_ = addChild(UIManager.getUISkin(Texture.TEXT_BG_6)) as UISkin;
         _loc4_ = addChild(new Label(StringUtil.substitute(GL.WHO_HERO,param1.name),TextFormatLib.format_0xFFFFFF_12px)) as Label;
         addChild(this._readyState);
         _loc3_.setSize(_loc2_,_loc7_);
         _loc4_.x = 0;
         _loc4_.y = 2;
         _loc4_.autoSize = TextFieldAutoSize.CENTER;
         _loc4_.width = _loc2_;
         if(param1.type == 0)
         {
            _loc12_ = addChildAt(UIManager.getUISkin(Texture.LEADER_ICON),1) as UISkin;
            _loc12_.x = 2;
            _loc12_.y = 2;
         }
         var _loc10_:UISkin = addChild(UIManager.getUISkin(Texture.LINE_2)) as UISkin;
         _loc10_.setSize(_loc2_,2);
         _loc10_.y = 24;
         this._slots = new Vector.<ReadySlot>(_loc6_,true);
         var _loc11_:int = 0;
         while(_loc11_ < _loc6_)
         {
            this._slots[_loc11_] = addChild(new ReadySlot()) as ReadySlot;
            this._slots[_loc11_].dragable = false;
            this._slots[_loc11_].setSize(50,50);
            this._slots[_loc11_].x = 20 + (this._slots[_loc11_].width + 20) * (_loc11_ % 2);
            this._slots[_loc11_].y = _loc8_ + (this._slots[_loc11_].height + _loc9_) * int(_loc11_ / 2);
            this._slots[_loc11_].slotbg.alpha = 1;
            _loc11_++;
         }
      }
      
      public function updateReadyHero(param1:Array, param2:Boolean, param3:Object, param4:Boolean = false, param5:Boolean = true) : void
      {
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         var _loc8_:HeroDetailData = null;
         var _loc11_:* = undefined;
         var _loc9_:Object = param3;
         var _loc10_:Boolean = false;
         if(param1)
         {
            _loc7_ = int(param1.length);
            _loc6_ = int(this._slots.length - 1);
            while(_loc6_ > -1)
            {
               for(_loc11_ in _loc9_)
               {
                  if(param1[_loc6_].hid == _loc9_[_loc11_].hid)
                  {
                     _loc8_ = new HeroDetailData(param1[_loc6_],_loc9_[_loc11_].uname);
                     break;
                  }
                  _loc8_ = new HeroDetailData(param1[_loc6_]);
               }
               this._slots[_loc6_].setItem(_loc8_,false,true,true);
               _loc6_--;
            }
         }
         else
         {
            _loc6_ = int(this._slots.length - 1);
            while(_loc6_ > -1)
            {
               this._slots[_loc6_].clearInfo();
               _loc6_--;
            }
         }
      }
      
      public function get slots() : Vector.<ReadySlot>
      {
         return this._slots;
      }
   }
}

