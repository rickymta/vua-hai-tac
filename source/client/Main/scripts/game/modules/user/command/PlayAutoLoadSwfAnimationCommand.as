package game.modules.user.command
{
   import flash.events.Event;
   import game.modules.user.model.AutoLoadSwfAnimationADT;
   import mmo.Core;
   import mmo.utils.AutoLoadMovieClip;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.DisplayHelper;
   
   public class PlayAutoLoadSwfAnimationCommand extends SimpleCommand
   {
      
      private var animation:AutoLoadMovieClip;
      
      public function PlayAutoLoadSwfAnimationCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var notification:INotification = param1;
         var data:AutoLoadSwfAnimationADT = notification.getBody() as AutoLoadSwfAnimationADT;
         if(data)
         {
            if(this.animation == null)
            {
               this.animation = new AutoLoadMovieClip();
               this.animation.setData(data.className,data.swfPath);
               this.animation.mouseChildren = false;
               this.animation.mouseEnabled = false;
               this.animation.x = data.stagePostion.x;
               this.animation.y = data.stagePostion.y;
               if(data.parent != null)
               {
                  data.parent.addChild(this.animation);
               }
               else
               {
                  Core.mainView.addChild(this.animation);
               }
               this.animation.addEventListener(AutoLoadMovieClip.event_playComplete,function(param1:Event):void
               {
                  param1.stopImmediatePropagation();
                  if(animation)
                  {
                     animation.stop();
                     animation.dispose();
                     DisplayHelper.removeFromStage(animation);
                     animation = null;
                  }
               });
               this.animation.play(1);
            }
         }
      }
   }
}

