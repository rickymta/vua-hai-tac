package gemInlay.command
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import gemInlay.proxy.GemInlayProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GemInlayCommand extends SimpleCommand
   {
      
      public static const NAME:String = "GemInlayCommand";
      
      public function GemInlayCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         if(!AppFacade.instance.hasProxy(GemInlayProxy.NAME))
         {
            AppFacade.instance.registerProxy(new GemInlayProxy());
         }
         var _loc3_:GemInlayProxy = this.facade.retrieveProxy(GemInlayProxy.NAME) as GemInlayProxy;
         switch(param1.getName())
         {
            case NoticeConst.GEM_FUSE_ALL:
               _loc3_.fuseAll(int(param1.getBody()));
               break;
            case NoticeConst.GEM_FUSE:
               _loc3_.fuse(param1.getBody() as Array);
               break;
            case NoticeConst.GEM_SPLIT:
               _loc3_.split(param1.getBody() as Array);
               break;
            case NoticeConst.GEM_ENCHASE:
               _loc3_.enchase(param1.getBody() as Array);
               break;
            case NoticeConst.GEM_REPLACE:
               _loc3_.replace(param1.getBody() as Array);
               break;
            case NoticeConst.CS_GEM_AUTO_POUR:
               _loc3_.pourExp(int(param1.getBody()));
               break;
            case NoticeConst.CS_BUY_GEM_EXP:
               _loc3_.buyExp(_loc2_);
               break;
            case NoticeConst.CS_GEM_ALLEXCHANGE:
               _loc3_.exchangeGem(_loc2_);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function!");
         }
      }
   }
}

