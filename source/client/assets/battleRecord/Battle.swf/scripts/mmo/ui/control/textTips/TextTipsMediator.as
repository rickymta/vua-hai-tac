package mmo.ui.control.textTips
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.utils.Guid;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TextTipsMediator extends Mediator
   {
      
      private static var textList:Object = {};
      
      private static var imgList:Object = {};
      
      private static var textContainer:Sprite = new Sprite();
      
      public static const NAME:String = "TextTipsMediator";
      
      private var tipQueue:Vector.<TextTipView> = new Vector.<TextTipView>();
      
      public function TextTipsMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.POP_TEXT_TIPS:
               this.textTipsHandle(param1.getBody());
               break;
            case NoticeConst.POP_IMG_TIPS:
               this.imgTipsHandle(param1.getBody());
               break;
            case NoticeConst.STAGE_RESIZE:
               this.reLayout();
         }
      }
      
      private function textTipsHandle(param1:Object) : void
      {
         var _loc9_:Boolean = false;
         var _loc2_:String = "";
         var _loc3_:TextFormat = null;
         var _loc4_:Point = null;
         var _loc5_:Number = 1.5;
         var _loc6_:Boolean = false;
         var _loc7_:UISprite = null;
         var _loc8_:Number = 2.5;
         var _loc10_:Number = -100;
         var _loc11_:Number = 0;
         if(param1.offsetY)
         {
            _loc10_ = Number(param1.offsetY);
         }
         if(param1.offsetX)
         {
            _loc11_ = Number(param1.offsetX);
         }
         if(param1.queue)
         {
            _loc9_ = Boolean(param1.queue);
         }
         if(param1.delay)
         {
            _loc8_ = Number(param1.delay);
         }
         if(param1.hasOwnProperty("text"))
         {
            _loc2_ = param1.text;
         }
         if(param1.hasOwnProperty("textFormat"))
         {
            _loc3_ = param1.textFormat;
         }
         if(param1.hasOwnProperty("point"))
         {
            _loc4_ = param1.point;
         }
         if(param1.hasOwnProperty("runTime"))
         {
            _loc5_ = Number(param1.runTime);
         }
         if(param1.hasOwnProperty("isSameTarget"))
         {
            _loc6_ = Boolean(param1.isSameTarget);
         }
         if(param1.hasOwnProperty("win"))
         {
            _loc7_ = param1.win;
         }
         this.alertText(_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_,_loc8_,_loc9_,_loc10_,_loc11_);
      }
      
      private function alertText(param1:String, param2:TextFormat, param3:Point, param4:Number, param5:Boolean, param6:UISprite, param7:Number, param8:Boolean, param9:Number, param10:Number) : void
      {
         var textSprite:TextTipView = null;
         var upT:TextTipView = null;
         var downT:TextTipView = null;
         var i:int = 0;
         var textSpName:String = null;
         var text:String = param1;
         var textFormat:TextFormat = param2;
         var position:Point = param3;
         var runTime:Number = param4;
         var isSameTarget:Boolean = param5;
         var win:UISprite = param6;
         var delay:Number = param7;
         var queue:Boolean = param8;
         var offsetY:Number = param9;
         var offsetX:Number = param10;
         textSprite = new TextTipView(text,textFormat);
         textSprite.mouseEnabled = false;
         textSprite.mouseChildren = false;
         textSprite.name = Guid.getUID();
         textSprite.isSameTargetTips = isSameTarget;
         if(position != null)
         {
            textSprite.isCenter = false;
            textSprite.x = position.x;
            textSprite.y = position.y;
            textSprite.resetLocationScaleForBase();
            textSprite.reLocation();
         }
         else
         {
            textSprite.isCenter = true;
            textSprite.y = (Core.stgH - textSprite.height >> 1) + offsetY;
            textSprite.x = (Core.stgW - textSprite.width >> 1) + offsetX;
         }
         if(queue)
         {
            textSprite.index = this.tipQueue.length;
            this.tipQueue[textSprite.index] = textSprite;
            if(textSprite.index > 0)
            {
               i = textSprite.index;
               while(i > 0)
               {
                  upT = this.tipQueue[i - 1];
                  downT = this.tipQueue[i];
                  upT.y = downT.y - upT.height;
                  i--;
               }
            }
         }
         else
         {
            for(textSpName in textList)
            {
               if(textSprite.isCenter && Boolean(textList[textSpName].isCenter))
               {
                  textList[textSpName].y -= textSprite.height;
               }
               else if(textSprite.isSameTargetTips && Boolean(textList[textSpName].isSameTargetTips))
               {
                  textList[textSpName].y -= textList[textSpName].height;
               }
            }
         }
         textList[textSprite.name] = textSprite;
         if(win != null)
         {
            win.addChild(textSprite);
         }
         else
         {
            Core.topView.addChild(textSprite);
         }
         TweenLite.to(textSprite,runTime,{
            "delay":delay,
            "alpha":0,
            "onComplete":function():void
            {
               if(textSprite.index != -1)
               {
                  tipQueue.splice(textSprite.index,1);
                  _changeQueueIndex();
               }
               textSprite.parent && textSprite.parent.removeChild(textSprite);
               textSprite.dispose();
               delete textList[textSprite.name];
            }
         });
      }
      
      private function _changeQueueIndex() : void
      {
         var _loc1_:* = int(this.tipQueue.length - 1);
         while(_loc1_ > -1)
         {
            this.tipQueue[_loc1_].index = _loc1_;
            _loc1_--;
         }
      }
      
      private function reLayout() : void
      {
         var _loc1_:TextTipView = null;
         var _loc2_:Bitmap = null;
         for each(_loc1_ in textList)
         {
            if(_loc1_.isCenter)
            {
               _loc1_.x = Core.stgW - _loc1_.width >> 1;
               _loc1_.y = (Core.stgH - _loc1_.height >> 1) - 100;
            }
            else
            {
               _loc1_.reLocation();
            }
         }
         for each(_loc2_ in imgList)
         {
            _loc2_.x = Core.stgW - _loc2_.width >> 1;
            _loc2_.y = (Core.stgH - _loc2_.height >> 1) - 100;
         }
      }
      
      private function alertImg(param1:BitmapData, param2:Point) : void
      {
         var img:Bitmap = null;
         var imgData:BitmapData = param1;
         var position:Point = param2;
         img = new Bitmap();
         img.bitmapData = imgData;
         img.name = Guid.getUID();
         imgList[img.name] = img;
         Core.topView.addChild(img);
         if(position != null)
         {
            img.x = position.x;
            img.y = position.y;
         }
         else
         {
            img.x = Core.stgW - img.width >> 1;
            img.y = (Core.stgH - img.height >> 1) - 100;
         }
         TweenLite.to(img,2,{
            "delay":0.5,
            "y":img.y - 40,
            "alpha":0,
            "onComplete":function():void
            {
               Core.topView && Core.topView.removeChild(img);
               img = null;
               delete imgList[imgList.name];
            }
         });
      }
      
      private function imgTipsHandle(param1:Object) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:Point = null;
         if(param1.hasOwnProperty("imgData"))
         {
            _loc2_ = param1.imgData;
         }
         if(param1.hasOwnProperty("point"))
         {
            _loc3_ = param1.point;
         }
         this.alertImg(_loc2_,_loc3_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.POP_TEXT_TIPS,NoticeConst.POP_IMG_TIPS,NoticeConst.STAGE_RESIZE];
      }
   }
}

