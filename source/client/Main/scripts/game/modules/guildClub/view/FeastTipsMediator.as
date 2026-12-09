package game.modules.guildClub.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.modules.guildClub.FeastUtil;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class FeastTipsMediator extends Mediator
   {
      
      public static var NAME:String = "GUILDFEASTTIPSMEDIATOR";
      
      public function FeastTipsMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this.getView().btnFeast.addEventListener(MouseEvent.CLICK,this.clickHandler);
         this.getView().addEventListener(ModuleEvent.modulePart_Show,this.moduleShowEvent);
      }
      
      private function moduleShowEvent(param1:Event) : void
      {
         this.getView().visible = GameScene.getCurrentScene() == GameScene.TOWN;
         var _loc2_:String = Globalization.getString("Gl.10") + this.getFeastTime();
         this.getView().setToolTip(_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SCENE_CHANGE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SCENE_CHANGE:
               this.getView().visible = GameScene.getCurrentScene() == GameScene.TOWN;
         }
      }
      
      private function getFeastTime() : String
      {
         var _loc1_:Date = new Date();
         _loc1_.time = FeastUtil.feastTime;
         return StringUtil.substitute(Globalization.getString("Gl.11"),_loc1_.hours,_loc1_.minutes);
      }
      
      private function clickHandler(param1:Event) : void
      {
         if(TimeManager.getInstance().getTime() >= FeastUtil.feastTime)
         {
            sendNotification(NoticeConst.ENTER_CLUB);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.12") + this.getFeastTime(),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function getView() : FeastTips
      {
         return this.viewComponent as FeastTips;
      }
      
      public function change() : void
      {
      }
   }
}

