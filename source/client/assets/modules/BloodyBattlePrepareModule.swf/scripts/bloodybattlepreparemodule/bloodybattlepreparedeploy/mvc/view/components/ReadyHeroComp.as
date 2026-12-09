package bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.view.components
{
   import bloodybattlepreparemodule.utils.GL;
   import bloodybattlepreparemodule.utils.Texture;
   import bloodybattlepreparemodule.vo.MemberVO;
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
      
      public function ReadyHeroComp(param1:MemberVO, param2:Boolean)
      {
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc13_:UISkin = null;
         super();
         this._data = param1;
         var _loc3_:Number = 160;
         if(param2)
         {
            _loc6_ = 265;
            _loc8_ = 295;
            _loc7_ = 5;
            _loc9_ = 50;
            _loc10_ = 25;
         }
         else
         {
            _loc6_ = 80;
            _loc8_ = 100;
            _loc7_ = 2;
            _loc9_ = 30;
            _loc10_ = 20;
         }
         this._readyState = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._readyState.x = 0;
         this._readyState.autoSize = TextFieldAutoSize.CENTER;
         this._readyState.width = _loc3_;
         if(param1.isSelf)
         {
            if(param2)
            {
               _loc4_ = addChild(UIManager.getUISkin(Texture.TEXT_BG_6)) as UISkin;
            }
            else
            {
               _loc4_ = addChild(UIManager.getUISkin(Texture.SELECT_MASK)) as UISkin;
            }
            _loc5_ = addChild(new Label(GL.MY_HERO,TextFormatLib.format_0xFFFFFF_12px)) as Label;
            addChild(this._readyState);
            this._readyState.y = _loc6_;
            this._readyState.htmlText = GL.DRAG_HERO_TIP;
         }
         else
         {
            _loc4_ = addChild(UIManager.getUISkin(Texture.TEXT_BG_6)) as UISkin;
            _loc5_ = addChild(new Label(StringUtil.substitute(GL.WHO_HERO,param1.name),TextFormatLib.format_0xFFFFFF_12px)) as Label;
            addChild(this._readyState);
            this._readyState.y = 80;
            this._readyState.htmlText = GL.NOT_READY;
         }
         _loc4_.setSize(_loc3_,_loc8_);
         _loc5_.x = 0;
         _loc5_.y = 2;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         _loc5_.width = _loc3_;
         if(param1.type == 0)
         {
            _loc13_ = addChildAt(UIManager.getUISkin(Texture.LEADER_ICON),1) as UISkin;
            _loc13_.x = 2;
            _loc13_.y = 2;
         }
         var _loc11_:UISkin = addChild(UIManager.getUISkin(Texture.LINE_2)) as UISkin;
         _loc11_.setSize(_loc3_,2);
         _loc11_.y = 24;
         this._slots = new Vector.<ReadySlot>(_loc7_,true);
         var _loc12_:int = 0;
         while(_loc12_ < _loc7_)
         {
            this._slots[_loc12_] = addChild(new ReadySlot()) as ReadySlot;
            this._slots[_loc12_].dragable = param1.isSelf;
            this._slots[_loc12_].setSize(50,50);
            this._slots[_loc12_].x = 20 + (this._slots[_loc12_].width + 20) * (_loc12_ % 2);
            this._slots[_loc12_].y = _loc9_ + (this._slots[_loc12_].height + _loc10_) * int(_loc12_ / 2);
            if(!param2 && !param1.isSelf)
            {
               this._slots[_loc12_].slotbg.alpha = 0.2;
            }
            else
            {
               this._slots[_loc12_].slotbg.alpha = 1;
            }
            _loc12_++;
         }
      }
      
      public function updateReadyHero(param1:Vector.<HeroDetailData>, param2:Boolean, param3:Boolean = false) : void
      {
         var _loc4_:* = 0;
         var _loc5_:int = 0;
         if(param1)
         {
            _loc5_ = int(param1.length);
            _loc4_ = int(this._slots.length - 1);
            while(_loc4_ > -1)
            {
               if(param2)
               {
                  if(param3)
                  {
                     if(_loc4_ < _loc5_)
                     {
                        this._slots[_loc4_].setItem(param1[_loc4_],true,true,true);
                     }
                  }
                  else
                  {
                     this._slots[_loc4_].dragable = false;
                  }
               }
               else
               {
                  this._slots[_loc4_].setItem(param1[_loc4_],false,true,true);
               }
               _loc4_--;
            }
            if(!param3)
            {
               this._readyState.htmlText = GL.READY;
            }
         }
         else
         {
            _loc4_ = int(this._slots.length - 1);
            while(_loc4_ > -1)
            {
               if(param2)
               {
                  this._slots[_loc4_].dragable = true;
               }
               else
               {
                  this._slots[_loc4_].clearInfo();
               }
               _loc4_--;
            }
            if(param2)
            {
               this._readyState.htmlText = GL.DRAG_HERO_TIP;
            }
            else
            {
               this._readyState.htmlText = GL.NOT_READY;
            }
         }
      }
      
      public function get data() : MemberVO
      {
         return this._data;
      }
      
      public function get slots() : Vector.<ReadySlot>
      {
         return this._slots;
      }
   }
}

