package format.view
{
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public class ReadySlot extends PersonSlot
   {
      
      public function ReadySlot()
      {
         super();
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:PersonSlot = null;
         var _loc5_:HeroDetailData = null;
         switch(param1)
         {
            case DragManager.DROP:
               if(_receiveDrag)
               {
                  _loc4_ = param2.sourceSp as PersonSlot;
                  _loc5_ = _loc4_.hero as HeroDetailData;
                  if(Boolean(hero && this.hero.hid != _loc5_.hid) && Boolean(hero.htid >= 11001) && hero.htid <= 11006)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("expeditionWorld.55"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                  }
                  else if((this.hero == null || this.hero.hid != _loc5_.hid) && _loc4_.numChildren == 3)
                  {
                     if(this.hero)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.CS_EXPEDITIONWORDCHANGEHERO,[false,this.hero]);
                        clearInfo();
                     }
                     setItem(_loc5_,true,true,true);
                     AppFacade.instance.sendNotification(NoticeConst.CS_EXPEDITIONWORDCHANGEHERO,[true,_loc5_]);
                  }
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function dragOver() : void
      {
         super.dragOver();
         if(hero.htid >= 11001 && hero.htid <= 11006)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.55"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_EXPEDITIONWORDCHANGEHERO,[false,this.hero]);
            clearInfo();
         }
      }
   }
}

