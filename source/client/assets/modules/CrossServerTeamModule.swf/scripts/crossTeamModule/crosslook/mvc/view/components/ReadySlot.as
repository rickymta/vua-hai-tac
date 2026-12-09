package crossTeamModule.crosslook.mvc.view.components
{
   import crossTeamModule.crossdeploy.mvc.view.components.PersonSlot;
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   
   public class ReadySlot extends crossTeamModule.crossdeploy.mvc.view.components.PersonSlot
   {
      
      public function ReadySlot()
      {
         super();
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:crossTeamModule.crossdeploy.mvc.view.components.PersonSlot = null;
         var _loc5_:HeroDetailData = null;
         switch(param1)
         {
            case DragManager.DROP:
               if(dragable && _receiveDrag)
               {
                  _loc4_ = param2.sourceSp as crossTeamModule.crossdeploy.mvc.view.components.PersonSlot;
                  _loc5_ = _loc4_.hero as HeroDetailData;
                  if((this.hero == null || this.hero.hid != _loc5_.hid) && _loc4_.numChildren == 3)
                  {
                     if(this.hero != null)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CROSSTEAM_UPDATE_FORMATIONARR,{
                           "oldHid":this.hero.hid,
                           "curHid":_loc5_.hid
                        });
                     }
                     if(this.hero)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CROSS_TEAM_MY_READY_HERO,[false,this.hero]);
                        clearInfo();
                     }
                     setItem(_loc5_,true,true,true);
                     AppFacade.instance.sendNotification(NoticeConst.CROSS_TEAM_MY_READY_HERO,[true,_loc5_]);
                  }
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function dragOver() : void
      {
         super.dragOver();
         AppFacade.instance.sendNotification(NoticeConst.CROSS_TEAM_MY_READY_HERO,[false,this.hero]);
         clearInfo();
      }
   }
}

