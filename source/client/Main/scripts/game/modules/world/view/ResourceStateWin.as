package game.modules.world.view
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.com.StateItem;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.time.TimeManager;
   
   public class ResourceStateWin extends PopUpWindow
   {
      
      private var listArr:Array;
      
      private var lbl:Label;
      
      private var btnOpen:ImgButton;
      
      private var btnHide:ImgButton;
      
      private var bmp:Bitmap;
      
      private var time:Number = 0.3;
      
      private var showPic:Bitmap;
      
      public function ResourceStateWin()
      {
         super(225,100,UIManager.getUISkin("win_blank"));
         this.setTitleImageData(AssetManager.getImgData("title_resState"));
         this.listArr = [];
         closeBtnVisible = false;
         this.visible = false;
         this.allowDrag = false;
         this.btnOpen = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         addChild(this.btnOpen);
         this.btnOpen.x = 206;
         this.btnOpen.y = -20;
         this.btnHide = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         addChild(this.btnHide);
         this.btnHide.x = this.btnOpen.x;
         this.btnHide.y = this.btnOpen.y;
         this.btnHide.addEventListener(MouseEvent.CLICK,this.clickShowButton);
         this.btnOpen.addEventListener(MouseEvent.CLICK,this.clickShowButton);
      }
      
      private function makePic() : Bitmap
      {
         removeChild(this.btnHide);
         removeChild(this.btnOpen);
         var _loc1_:BitmapData = new BitmapData(this.width,this.height,true,0);
         var _loc2_:Rectangle = this.getBounds(this);
         var _loc3_:Matrix = new Matrix();
         _loc3_.ty = _loc2_.y * -1;
         _loc1_.draw(this,_loc3_);
         addChild(this.btnHide);
         addChild(this.btnOpen);
         var _loc4_:Bitmap = new Bitmap(_loc1_);
         _loc4_.y = _loc2_.y;
         return _loc4_;
      }
      
      private function clickShowButton(param1:Event) : void
      {
         this.showPane(param1.currentTarget == this.btnOpen);
      }
      
      public function playEffect(param1:Boolean) : void
      {
         var dx:int = 0;
         var isShow:Boolean = param1;
         if(this.showPic)
         {
            return;
         }
         this.btnOpen.mouseEnabled = false;
         this.btnHide.mouseEnabled = false;
         this.showAll();
         this.showPic = this.makePic();
         addChild(this.showPic);
         if(isShow)
         {
            this.showPic.x = this.showPic.width;
            dx = 0;
         }
         else
         {
            dx = this.showPic.width;
            this.showPic.x = 0;
         }
         this.hideAll();
         TweenLite.to(this.showPic,this.time,{
            "x":dx,
            "onComplete":function():void
            {
               showPic.parent && showPic.parent.removeChild(showPic);
               showPic = null;
               btnOpen.mouseEnabled = true;
               btnHide.mouseEnabled = true;
               if(isShow)
               {
                  showAll();
               }
               else
               {
                  hideAll();
               }
            }
         });
      }
      
      public function showPane(param1:Boolean) : void
      {
         if(param1)
         {
            this.btnHide.visible = true;
            this.btnOpen.visible = false;
            this.playEffect(true);
         }
         else
         {
            this.btnHide.visible = false;
            this.btnOpen.visible = true;
            this.playEffect(false);
         }
      }
      
      public function hideAll() : void
      {
         titleBmp.visible = false;
         this.bg.visible = false;
         this.pane.visible = false;
      }
      
      public function showAll() : void
      {
         titleBmp.visible = true;
         this.bg.visible = true;
         this.pane.visible = true;
      }
      
      private function clear() : void
      {
         var _loc2_:UISprite = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.listArr.length)
         {
            _loc2_ = this.listArr[_loc1_];
            _loc2_.parent.removeChild(_loc2_);
            _loc2_.dispose();
            _loc1_++;
         }
         this.listArr.length = 0;
      }
      
      override public function show(param1:Object) : void
      {
         this.x = Core.stgW - 230;
         this.y = 175;
      }
      
      public function isNeedChange(param1:int, param2:Object) : Boolean
      {
         var _loc3_:StateItem = null;
         for each(_loc3_ in this.listArr)
         {
            if(param2.uid == MainData.getInstance().userData.uid)
            {
               return true;
            }
            if(_loc3_.pageid == param1 && _loc3_.resId == param2.resource_id)
            {
               return true;
            }
         }
         return false;
      }
      
      public function changeOccupyCD(param1:Number, param2:int) : Array
      {
         var _loc3_:StateItem = null;
         var _loc4_:* = int(this.listArr.length - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = this.listArr[_loc4_];
            if(_loc3_.resId == param2)
            {
               _loc3_.timers.nextTime += param1;
               return [_loc3_.pageid,_loc3_.port_id,_loc3_.resId,_loc3_.timers.nextTime];
            }
            _loc4_--;
         }
         return null;
      }
      
      public function refresh(param1:Array) : Array
      {
         var _loc6_:int = 0;
         var _loc9_:StateItem = null;
         var _loc10_:Number = NaN;
         var _loc2_:Array = [];
         this.visible = true;
         this.clear();
         var _loc3_:* = -10;
         var _loc4_:* = 0;
         var _loc5_:Array = WordMapUtil.getMaxResDataForPrestige(MainData.getInstance().userData.prestige_num);
         _loc6_ = int(_loc5_[1]);
         var _loc7_:int = int(_loc5_[0]);
         var _loc8_:int = 0;
         while(_loc8_ < _loc6_)
         {
            _loc9_ = new StateItem();
            addToPane(_loc9_);
            _loc9_.x = _loc4_;
            _loc9_.y = _loc3_ + _loc8_ * 125;
            if(_loc8_ == _loc6_ - 1 && MainData.getInstance().userData.prestige_num < _loc7_)
            {
               _loc9_.init(_loc7_);
            }
            else
            {
               _loc9_.init(param1[_loc8_]);
            }
            if(param1[_loc8_])
            {
               _loc2_[_loc2_.length] = [param1[_loc8_].page_id,param1[_loc8_].port_id,param1[_loc8_].resource_id,param1[_loc8_].due_time];
               _loc10_ = TimeManager.setTimezoneOffset(param1[_loc8_].dueTime * 1000).time - TimeManager.getInstance().getTime();
               if(_loc10_ < 0)
               {
                  _loc9_.init(null);
               }
            }
            this.listArr.push(_loc9_);
            _loc8_++;
         }
         setSize(230,this.listArr.length * 120 + 50);
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         if(this.showPic)
         {
            TweenLite.killTweensOf(this.showPic);
         }
         this.clear();
         super.dispose();
      }
   }
}

