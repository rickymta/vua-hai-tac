package game.soundPlay
{
   import flash.events.Event;
   import flash.media.SoundChannel;
   
   public class SoundEvent extends Event
   {
      
      public static const START_PLAY:String = "startPlay";
      
      private var _soundChannel:SoundChannel;
      
      public function SoundEvent(param1:String, param2:SoundChannel)
      {
         super(param1,false,false);
         this._soundChannel = param2;
      }
      
      public function get soundChannel() : SoundChannel
      {
         return this._soundChannel;
      }
      
      override public function clone() : Event
      {
         return new SoundEvent(type,this.soundChannel);
      }
      
      override public function toString() : String
      {
         return formatToString("SoundEvent","soundChannel");
      }
   }
}

