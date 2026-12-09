package game.modules.effect
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.*;
   import game.manager.AssetManager;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowEffectCommand extends SimpleCommand
   {
      
      public function ShowEffectCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var container:DisplayObjectContainer = null;
         var notification:INotification = param1;
         var data:Object = notification.getBody();
         var mc:MovieClip = AssetManager.getMc(data.mc);
         switch(data.module)
         {
            case ModuleName.module_Strengthen:
               container = ModuleManager.instance.getContent(data.module) as DisplayObjectContainer;
               if(data.mc == "ParticleMC")
               {
                  mc.x = 543;
                  mc.y = 190;
                  if(data.curY)
                  {
                     mc.y = 190 + data.curY;
                  }
               }
               else if(data.mc == "reinforceFine_success")
               {
                  mc.x = 552;
                  mc.y = 180;
               }
               else
               {
                  mc.x = 532;
                  mc.y = 108;
               }
               break;
            case ModuleName.module_CaptainWin:
               mc.x = (Core.stgW - mc.width) / 2 - 70;
               mc.y = (Core.stgH - mc.height) / 2;
               break;
            case ModuleName.module_Formation:
               container = ModuleManager.instance.getContent(data.module) as DisplayObjectContainer;
               mc.x = 530;
               mc.y = 120;
               break;
            case ModuleName.COPY_ARMY:
               container = ModuleManager.instance.getContent(data.module) as DisplayObjectContainer;
               mc.x = 530;
               mc.y = 120;
               break;
            case ModuleName.module_BaseShipCabin:
               container = ModuleManager.instance.getContent(data.module) as DisplayObjectContainer;
               if(data.mc == "ParticleMC")
               {
                  mc.x = 55;
                  mc.y = 90;
               }
               else
               {
                  mc.x = 195;
                  mc.y = -30;
               }
               break;
            default:
               mc.x = (Core.stgW - mc.width) / 2;
               mc.y = (Core.stgH - mc.height) / 2;
         }
         mc.addEventListener("over",this.overHandler);
         with(mc)
         {
            addFrameScript(totalFrames - 1,function():void
            {
               dispatchEvent(new Event("over"));
            });
         }
         if(container)
         {
            container.addChild(mc);
         }
         else
         {
            Core.stg.addChild(mc);
         }
      }
      
      private function overHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.stop();
         _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
      }
   }
}

