package game.chapter
{
   import game.data.MainData;
   import game.manager.UrlManager;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TownInCommand extends SimpleCommand
   {
      
      public function TownInCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(MainData.getInstance().userData.isFirstGame)
         {
            sendNotification(NoticeConst.TASK_CHAPTERSHOW,UrlManager.getChapterEffectUrl(MainData.getInstance().taskData.firstGameEffectid));
            MainData.getInstance().userData.isFirstGame = false;
         }
      }
   }
}

