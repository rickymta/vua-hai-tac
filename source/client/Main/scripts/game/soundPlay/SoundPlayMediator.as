package game.soundPlay
{
   import game.data.PirateMediator;
   import game.manager.UrlManager;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoundPlayMediator extends PirateMediator
   {
      
      private var bgmPlayer:BGMSoundPlayer;
      
      private const NAME:String = "SoundPlayMediator";
      
      public function SoundPlayMediator()
      {
         super(this.NAME);
         this.bgmPlayer = new BGMSoundPlayer();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.PLAY_BGM,NoticeConst.STOP_BGM,NoticeConst.OFF_VOLUME,NoticeConst.ON_VOLUME];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         switch(param1.getName())
         {
            case NoticeConst.PLAY_BGM:
               _loc2_ = param1.getBody().name.toString();
               this.bgmPlayer.play(Config.mainAssetsPath + UrlManager.getBGMUrl(_loc2_));
               break;
            case NoticeConst.STOP_BGM:
               this.bgmPlayer.stop();
               break;
            case NoticeConst.OFF_VOLUME:
               this.bgmPlayer.volumeSwitch = false;
               break;
            case NoticeConst.ON_VOLUME:
               this.bgmPlayer.volumeSwitch = true;
         }
      }
   }
}

