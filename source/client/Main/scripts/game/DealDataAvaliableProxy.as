package game
{
   import flash.events.Event;
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.formation.FormationManager;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class DealDataAvaliableProxy extends Proxy
   {
      
      public static const NAME:String = "game.DealDataAvaliableProxy";
      
      public function DealDataAvaliableProxy()
      {
         super(NAME);
         MainData.getInstance().groupData.addEventListener(BindableData.AVAILABLE,this.availableHandler);
      }
      
      private function availableHandler(param1:Event) : void
      {
         MainData.getInstance().groupData.removeEventListener(BindableData.AVAILABLE,this.availableHandler);
         MainData.getInstance().groupData.roleModle.bindSetter("level",this.openFormationHandler);
      }
      
      private function openFormationHandler(param1:Object) : void
      {
         var _loc4_:Array = null;
         var _loc2_:int = int(MainData.getInstance().ownFormationsData.formationsList.length);
         var _loc3_:int = FormationManager.getNextFormationOpenLvByFormationNum(_loc2_);
         if(_loc3_ == int(param1))
         {
            if(MainData.getInstance().ownFormationsData.available)
            {
               _loc4_ = FormationManager.getFormationDataByOpenLv(_loc3_,MainData.getInstance().groupData.roleModle.hid);
               MainData.getInstance().ownFormationsData.addFormations(_loc4_);
            }
            sendNotification(NoticeConst.NEW_FORMATION);
         }
      }
   }
}

