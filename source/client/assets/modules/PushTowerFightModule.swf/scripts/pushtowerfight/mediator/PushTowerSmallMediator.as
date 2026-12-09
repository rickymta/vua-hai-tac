package pushtowerfight.mediator
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import pushtowerfight.model.vo.DataVO;
   import pushtowerfight.model.vo.LevelVO;
   import pushtowerfight.view.PushCopySmallView;
   
   public class PushTowerSmallMediator extends PirateMediator implements IMediator
   {
      
      public static const Name:String = "PushTowerSmallMediator";
      
      public function PushTowerSmallMediator(param1:Object = null)
      {
         super(Name,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.PUSH_TOWER_SMALL_DATA];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.PUSH_TOWER_SMALL_DATA:
               this.showSmall(param1.getBody());
         }
      }
      
      public function showSmall(param1:Object) : void
      {
         var _loc2_:DataVO = param1.dataVo as DataVO;
         var _loc3_:LevelVO = param1.levelVo as LevelVO;
         this.getView().nowPos.text = _loc3_.name;
         this.getView().addArms(_loc2_,_loc3_);
      }
      
      public function getView() : PushCopySmallView
      {
         return this.viewComponent as PushCopySmallView;
      }
   }
}

