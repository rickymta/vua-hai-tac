package devilfruittreemodule.mvc.view.components
{
   import com.greensock.TweenLite;
   import devilfruittreemodule.mvc.view.utils.GL;
   import devilfruittreemodule.mvc.view.utils.Texture;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   
   public class TopComp extends UISprite
   {
      
      public static const EVENT_VIEW_USER_INFO:String = "eventViewUserInfo";
      
      public static const EVENT_VIEW_GUILD:String = "eventViewGuild";
      
      public static const BTN_SPREAD:String = "btnSpreadTopComp";
      
      public static const BTN_FURL:String = "btnFurlTopComp";
      
      public static const BTN_KILL_REFRESH_CD:String = "btnKillRefreshCDTopComp";
      
      private var _spreadAndfurl:UISprite;
      
      private var _tabPane:TabPane;
      
      private var _content:Vector.<UISprite>;
      
      private var _myTotalData:Label;
      
      public var w:Number = 242;
      
      private var _btnW:Number = 20;
      
      public function TopComp()
      {
         var _loc9_:UISkin = null;
         var _loc10_:TopItemComp = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         super();
         this._spreadAndfurl = addChild(new UISprite()) as UISprite;
         var _loc1_:ImgButton = this._spreadAndfurl.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_SPREAD))) as ImgButton;
         _loc1_.name = TopComp.BTN_SPREAD;
         _loc1_.visible = false;
         var _loc2_:ImgButton = this._spreadAndfurl.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_FURL))) as ImgButton;
         _loc2_.name = TopComp.BTN_FURL;
         _loc1_.x = _loc2_.x = -this._btnW;
         var _loc3_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc4_:UISkin = _loc3_.addChild(UIManager.getUISkin(Texture.BLACK_BG)) as UISkin;
         _loc4_.setSize(this.w,346);
         var _loc5_:Label = _loc3_.addChild(new Label(GL.TOP_TITLE,TextFormatLib.format_0xFFB932_14px)) as Label;
         _loc5_.x = (this.w >> 1) - (_loc5_.width >> 1);
         _loc5_.y = 6;
         var _loc6_:Label = _loc3_.addChild(new Label(GL.TOP_TITLE_TOP,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc6_.x = 4;
         var _loc7_:Label = _loc3_.addChild(new Label(GL.TOP_TITLE_NAME,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc7_.x = 60;
         var _loc8_:Label = _loc3_.addChild(new Label(GL.TOP_TITLE_CONTRIBUTION,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc8_.x = 150;
         _loc6_.y = _loc7_.y = _loc8_.y = 56;
         _loc12_ = 0;
         while(_loc12_ < 2)
         {
            _loc9_ = _loc3_.addChild(UIManager.getUISkin(Texture.LINE2)) as UISkin;
            if(_loc12_ == 0)
            {
               _loc9_.y = 76;
            }
            else
            {
               _loc9_.y = 316;
            }
            _loc9_.setSize(this.w,2);
            _loc12_++;
         }
         this._tabPane = _loc3_.addChild(new TabPane([GL.TOP_PERSON,GL.TOP_GUILD],0,68,0,0,UIManager.getMultiUISkin(Texture.BUTTON_2),0)) as TabPane;
         this._tabPane.Gap = 35;
         this._tabPane.x = 40;
         this._tabPane.y = 54;
         this._content = Vector.<UISprite>([new UISprite(),new UISprite()]);
         this._content.fixed = true;
         var _loc11_:int = 2;
         _loc12_ = 0;
         while(_loc12_ < _loc11_)
         {
            this._tabPane.addToTab(this._content[_loc12_],_loc12_);
            this._content[_loc12_].x = -28;
            this._content[_loc12_].y = 28;
            _loc13_ = 0;
            while(_loc13_ < 11)
            {
               if(_loc13_ == 0)
               {
                  _loc10_ = new TopItemComp(TextFormatLib.format_verdana_0xff0000_12px);
               }
               else if(_loc13_ == 1)
               {
                  _loc10_ = new TopItemComp(TextFormatLib.format_0x00A8FF_12px);
               }
               else if(_loc13_ == 2)
               {
                  _loc10_ = new TopItemComp(TextFormatLib.format_Verdana_0xFFB932_12px);
               }
               else if(_loc13_ == 10)
               {
                  _loc10_ = new TopItemComp(TextFormatLib.format_Verdana_0x00FF00_12px);
               }
               else
               {
                  _loc10_ = new TopItemComp(TextFormatLib.format_Verdana_0xFFFFFF_12px);
               }
               _loc10_.y = _loc13_ * 21;
               this._content[_loc12_].addChild(_loc10_);
               _loc13_++;
            }
            _loc12_++;
         }
         var _loc14_:Label = _loc3_.addChild(new Label(GL.TOP_CONTRIBUTION_TOTAL + "：",TextFormatLib.format_0x00FFED_14px)) as Label;
         _loc14_.x = 10;
         this._myTotalData = _loc3_.addChild(new Label("",TextFormatLib.format_0x00FFED_14px)) as Label;
         this._myTotalData.x = _loc14_.x + _loc14_.textWidth + 4;
         _loc14_.y = this._myTotalData.y = 320;
         addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = null;
         if(param1.target is DisplayObject)
         {
            _loc2_ = param1.target as DisplayObject;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc2_.name)
                  {
                     case TopComp.BTN_SPREAD:
                        this.narrowing(true);
                        break;
                     case TopComp.BTN_FURL:
                        this.narrowing(false);
                  }
            }
         }
      }
      
      public function narrowing(param1:Boolean) : void
      {
         var complete:Function = null;
         var isSpread:Boolean = param1;
         complete = function():void
         {
            if(isSpread)
            {
               (_spreadAndfurl.getChildAt(0) as ImgButton).visible = false;
               (_spreadAndfurl.getChildAt(1) as ImgButton).visible = true;
            }
            else
            {
               (_spreadAndfurl.getChildAt(0) as ImgButton).visible = true;
               (_spreadAndfurl.getChildAt(1) as ImgButton).visible = false;
            }
            mouseEnabled = true;
            mouseChildren = true;
         };
         mouseEnabled = false;
         mouseChildren = false;
         if(isSpread)
         {
            TweenLite.to(this,0.3,{
               "x":"-" + String(this.w),
               "onComplete":complete
            });
         }
         else
         {
            TweenLite.to(this,0.3,{
               "x":String(this.w),
               "onComplete":complete
            });
         }
      }
      
      public function topUpdate(param1:int, param2:Vector.<Vector.<String>>) : void
      {
         var _loc3_:* = 0;
         var _loc4_:int = 0;
         if(Boolean(param2) && Boolean(param2.length))
         {
            _loc4_ = param2.length - 1;
            if(_loc4_ > 9)
            {
               _loc4_ = 9;
            }
            _loc3_ = _loc4_;
            while(_loc3_ > -1)
            {
               (this._content[param1].getChildAt(_loc3_) as TopItemComp).setData(String(_loc3_ + 1),param2[_loc3_][0],param2[_loc3_][1],param2[_loc3_][2]);
               _loc3_--;
            }
         }
      }
      
      public function myTopUpdate(param1:int, param2:String, param3:String, param4:String) : void
      {
         (this._content[param1].getChildAt(10) as TopItemComp).setData(param2,param3,param4);
      }
      
      public function myDonationUpdate(param1:int) : void
      {
         var _loc2_:Label = (this._content[0].getChildAt(10) as TopItemComp).valueLabel;
         var _loc3_:Label = (this._content[1].getChildAt(10) as TopItemComp).valueLabel;
         _loc2_.text = String(int(_loc2_.text) + param1);
      }
      
      override public function dispose() : void
      {
         removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.dispose();
      }
      
      public function get myTotalData() : Label
      {
         return this._myTotalData;
      }
   }
}

