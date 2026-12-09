package mmo.ui.control.textTips
{
   import com.greensock.TweenLite;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.utils.Guid;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ImgAndTextTipsMediator extends Mediator
   {
      
      public static const NAME:String = "ImgAndTextTipsMediator";
      
      private static var popList:Object = {};
      
      public function ImgAndTextTipsMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      private function alertTips(param1:Array, param2:TextFormat, param3:Point, param4:Boolean, param5:Number, param6:UISprite) : void
      {
         var listContainer:UISprite = null;
         var info:Object = null;
         var tipsView:ImgAndTextTipsView = null;
         var conName:String = null;
         var tipsInfo:Array = param1;
         var textFormat:TextFormat = param2;
         var point:Point = param3;
         var isMove:Boolean = param4;
         var runTime:Number = param5;
         var win:UISprite = param6;
         var i:int = 0;
         var h:Number = ImgAndTextTipsView.ICON_SIZE * tipsInfo.length;
         listContainer = new UISprite();
         listContainer.mouseEnabled = false;
         listContainer.mouseChildren = false;
         for each(info in tipsInfo)
         {
            tipsView = new ImgAndTextTipsView(info.iconUrl,info.text,textFormat,info.textFilter);
            tipsView.y = ImgAndTextTipsView.ICON_SIZE * i;
            listContainer.addChild(tipsView);
            i++;
         }
         if(point != null)
         {
            listContainer.x = point.x;
            listContainer.y = point.y;
         }
         else
         {
            listContainer.x = Core.stgW - listContainer.width >> 1;
            listContainer.y = (Core.stgH - h >> 1) - 100;
         }
         listContainer.name = Guid.getUID();
         popList[listContainer.name] = listContainer;
         if(isMove)
         {
            for(conName in popList)
            {
               popList[conName].y -= h;
            }
         }
         if(win != null)
         {
            win.addChild(listContainer);
         }
         else
         {
            Core.topView.addChild(listContainer);
         }
         TweenLite.to(listContainer,runTime,{
            "delay":0.5,
            "alpha":0,
            "y":listContainer.y - 40,
            "onComplete":function():void
            {
               listContainer.parent && listContainer.parent.removeChild(listContainer);
               listContainer.dispose();
               delete popList[listContainer.name];
            }
         });
      }
      
      private function reLayout() : void
      {
         var _loc1_:UISprite = null;
         for each(_loc1_ in popList)
         {
            _loc1_.x = Core.stgW - _loc1_.width >> 1;
            _loc1_.y = Core.stgH - _loc1_.height >> 1;
         }
      }
      
      private function tipsHandle(param1:Object) : void
      {
         var _loc2_:Array = [];
         var _loc3_:TextFormat = null;
         var _loc4_:Point = null;
         var _loc5_:Boolean = true;
         var _loc6_:Number = 3.5;
         var _loc7_:UISprite = null;
         if(param1.hasOwnProperty("tipsInfo"))
         {
            _loc2_ = param1.tipsInfo;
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
            _loc6_ = Number(param1.runTime);
         }
         if(param1.hasOwnProperty("win"))
         {
            _loc7_ = param1.win;
         }
         if(param1.hasOwnProperty("isMove"))
         {
            _loc5_ = Boolean(param1.isMove);
         }
         this.alertTips(_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.POP_IMG_AND_TEXT_TIPS:
               this.tipsHandle(param1.getBody());
               break;
            case NoticeConst.STAGE_RESIZE:
               this.reLayout();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.POP_IMG_AND_TEXT_TIPS,NoticeConst.STAGE_RESIZE];
      }
   }
}

