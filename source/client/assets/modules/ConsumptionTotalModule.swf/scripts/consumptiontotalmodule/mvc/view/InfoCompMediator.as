package consumptiontotalmodule.mvc.view
{
   import consumptiontotalmodule.mvc.view.components.InfoComp;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class InfoCompMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "ConsumptionTotalInfoCompMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function InfoCompMediator(param1:InfoComp)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CONSUMPTION_TOTAL_VO_XML_READY,NoticeConst.CONSUMPTION_TOTAL_VO_INFO_READY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Vector.<Vector.<String>> = null;
         var _loc6_:* = 0;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.CONSUMPTION_TOTAL_VO_XML_READY:
               this.info.setInfoTipHitAndGradeNum(this._noteBody as Vector.<Vector.<String>>);
               break;
            case NoticeConst.CONSUMPTION_TOTAL_VO_INFO_READY:
               _loc3_ = int((this._noteBody as Array)[0]);
               this.info.updateGoldAccumTXT(String(_loc3_));
               _loc5_ = (this._noteBody as Array)[1];
               _loc6_ = int(_loc5_.length - 1);
               while(_loc6_ > -1)
               {
                  _loc4_ = int(_loc5_[_loc6_][1]);
                  if(_loc3_ >= _loc4_)
                  {
                     _loc2_ = _loc6_ + 1;
                     break;
                  }
                  _loc6_--;
               }
               this.info.setGradeMask(_loc2_);
         }
      }
      
      public function get info() : InfoComp
      {
         return viewComponent as InfoComp;
      }
   }
}

