package allBlue.view.component
{
   import allBlue.util.AllBlueUtil;
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class MaterialItemPile extends UISprite
   {
      
      private var _getItemTimer:Timer;
      
      public function MaterialItemPile()
      {
         super();
         this._getItemTimer = new Timer(AllBlueUtil.GET_ITEM_TIME);
         this._getItemTimer.addEventListener(TimerEvent.TIMER,this.onTimer);
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         if(this.numChildren <= 0)
         {
            this._getItemTimer.reset();
            this._getItemTimer = null;
            this.dispose();
            return;
         }
         var _loc2_:Number = 0;
         this._getItemTimer.delay = AllBlueUtil.GET_ITEM_TIME_SPACE;
         var _loc3_:MaterialIcon = this.getChildAt(this.numChildren - 1) as MaterialIcon;
         this.playItemToBag(_loc3_,0,true);
      }
      
      private function onGetItemRollOver(param1:MouseEvent) : void
      {
         var _loc2_:MaterialIcon = param1.target as MaterialIcon;
         this.playItemToBag(_loc2_);
      }
      
      private function playItemToBag(param1:MaterialIcon, param2:Number = 0, param3:Boolean = false) : void
      {
         var _loc7_:Array = null;
         var _loc8_:Point = null;
         var _loc4_:Bitmap = param1.clone();
         var _loc5_:Point = param1.localToGlobal(new Point(0,0));
         _loc4_.x = _loc5_.x;
         _loc4_.y = _loc5_.y;
         param1.parent && param1.parent.removeChild(param1);
         Core.mainView.addChild(_loc4_);
         var _loc6_:Point = new Point(Core.stgW - 100,2);
         TweenLite.to(_loc4_,0.5,{
            "x":_loc6_.x,
            "y":_loc6_.y,
            "scaleX":0.5,
            "scaleY":0.5,
            "visible":false,
            "delay":param2,
            "onComplete":this.completeHandler,
            "onCompleteParams":[_loc4_,param1,_loc5_,param3]
         });
         if(!param3)
         {
            _loc7_ = [{
               "iconUrl":param1.iconUrl,
               "text":StringUtil.substitute(Globalization.getString("AllBlue.3"),1,param1.iconName,param1.nameColor),
               "textFilter":param1.textFilter
            }];
            _loc8_ = new Point(_loc5_.x,_loc5_.y - 48);
            AppFacade.instance.sendNotification(NoticeConst.POP_IMG_AND_TEXT_TIPS,{
               "tipsInfo":_loc7_,
               "textFormat":TextFormatLib.format_0xE0FFFE_16px,
               "point":_loc8_,
               "isMove":false
            });
            param1.dispose();
            param1 = null;
         }
      }
      
      private function completeHandler(param1:Bitmap, param2:MaterialIcon, param3:Point, param4:Boolean) : void
      {
         var _loc5_:Array = null;
         var _loc6_:Point = null;
         param1.parent.removeChild(param1);
         param1.bitmapData.dispose();
         param1 = null;
         if(param4)
         {
            _loc5_ = [{
               "iconUrl":param2.iconUrl,
               "text":StringUtil.substitute(Globalization.getString("AllBlue.3"),1,param2.iconName,param2.nameColor),
               "textFilter":param2.textFilter
            }];
            _loc6_ = new Point(param3.x,param3.y - 48);
            AppFacade.instance.sendNotification(NoticeConst.POP_IMG_AND_TEXT_TIPS,{
               "tipsInfo":_loc5_,
               "textFormat":TextFormatLib.format_0xE0FFFE_16px,
               "point":_loc6_,
               "isMove":false
            });
            param2.dispose();
            param2 = null;
         }
      }
      
      public function itemToBag() : void
      {
         var _loc2_:MaterialIcon = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.numChildren)
         {
            _loc2_ = this.getChildAt(_loc1_) as MaterialIcon;
            _loc2_.addEventListener(MouseEvent.ROLL_OVER,this.onGetItemRollOver);
            _loc1_++;
         }
         this._getItemTimer.start();
      }
      
      public function stopAll() : void
      {
         var _loc1_:MaterialIcon = null;
         while(this.numChildren)
         {
            _loc1_ = this.removeChildAt(0) as MaterialIcon;
            _loc1_.removeEventListener(MouseEvent.ROLL_OVER,this.onGetItemRollOver);
         }
         if(this._getItemTimer)
         {
            this._getItemTimer.reset();
            this._getItemTimer = null;
         }
         this.dispose();
      }
   }
}

