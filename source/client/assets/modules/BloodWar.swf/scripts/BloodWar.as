package
{
   import bloodwar.commands.BloodWarCommand;
   import bloodwar.proxy.BloodWarProxy;
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class BloodWar extends Sprite implements IModule
   {
      
      public function BloodWar()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new BloodWarProxy());
         AppFacade.instance.registerMultiCommand(BloodWarCommand,NoticeConst.BLOOD_WAR_INIT,NoticeConst.CS_BLOOD_WAR_SERVER_RANK,NoticeConst.CS_BLOOD_WAR_START,NoticeConst.CS_BLOOD_WAR_ATTRIBUTE,NoticeConst.CS_BLOOD_WAR_TAKE_STAR,NoticeConst.CS_BLOOD_BUT_TAKE_COUNT,NoticeConst.CS_BLOOD_BUY_FAIL_COUNT,NoticeConst.CS_BLOOD_WAR_RECHALLENGE,NoticeConst.CS_BLOOD_ALLOCA_ALL,NoticeConst.CS_BLOOD_END_OPRATION,NoticeConst.CS_BLOOD_WAR_NOTIFY);
      }
      
      public function dispose() : void
      {
      }
   }
}

