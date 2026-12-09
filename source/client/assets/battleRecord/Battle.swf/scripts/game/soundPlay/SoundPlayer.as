package game.soundPlay
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class SoundPlayer extends EventDispatcher
   {
      
      protected var slm:SoundLoaderManager;
      
      private var soundLibrary:SoundLibrary;
      
      private var st:SoundTransform;
      
      private var isOnVolume:Boolean = true;
      
      protected var scPlayingVec:Vector.<SoundChannel>;
      
      private var _volume:Number = 0.8;
      
      private var tempSound:Sound;
      
      public function SoundPlayer()
      {
         super();
         this.soundLibrary = new SoundLibrary();
         this.slm = new SoundLoaderManager(this.soundLibrary);
         this.scPlayingVec = new Vector.<SoundChannel>();
         this.st = new SoundTransform();
         this.st.volume = this._volume;
      }
      
      public function play(param1:String, param2:Boolean = false, param3:uint = 1) : void
      {
         var url:String = param1;
         var isloadedPlay:Boolean = param2;
         var playTimes:uint = param3;
         this.tempSound = this.soundLibrary.get(url);
         if(this.tempSound)
         {
            this.startPlaySound(this.tempSound,playTimes);
         }
         else
         {
            this.slm.load(url,function():void
            {
               if(isloadedPlay)
               {
                  startPlaySound(soundLibrary.get(url),playTimes);
               }
            });
         }
      }
      
      private function startPlaySound(param1:Sound, param2:int) : void
      {
         var _loc3_:SoundChannel = param1.play(0,param2);
         if(!_loc3_)
         {
            return;
         }
         if(this.isOnVolume)
         {
            this.st.volume = this._volume;
            _loc3_.soundTransform = this.st;
         }
         else
         {
            this.st.volume = 0;
            _loc3_.soundTransform = this.st;
         }
         this.scPlayingVec.push(_loc3_);
         dispatchEvent(new SoundEvent(SoundEvent.START_PLAY,_loc3_));
      }
      
      public function stop() : void
      {
         var _loc1_:SoundChannel = null;
         while(true)
         {
            _loc1_ = this.scPlayingVec.pop();
            if(!_loc1_)
            {
               break;
            }
            _loc1_.stop();
         }
      }
      
      public function stopChannel(param1:SoundChannel) : void
      {
         var _loc2_:uint = this.scPlayingVec.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.scPlayingVec[_loc3_] === param1)
            {
               this.scPlayingVec.splice(_loc3_,1);
               param1.stop();
               break;
            }
            _loc3_++;
         }
      }
      
      public function get volume() : Number
      {
         return this._volume;
      }
      
      public function set volume(param1:Number) : void
      {
         this._volume = param1;
         this.setVolume(this._volume);
      }
      
      public function get volumeSwitch() : Boolean
      {
         return this.isOnVolume;
      }
      
      public function set volumeSwitch(param1:Boolean) : void
      {
         if(this.isOnVolume == param1)
         {
            return;
         }
         this.isOnVolume = param1;
         if(this.isOnVolume)
         {
            this.setVolume(this.volume);
         }
         else
         {
            this.setVolume(0);
         }
      }
      
      private function onSoundComplete(param1:Event) : void
      {
         var _loc2_:SoundChannel = param1.target as SoundChannel;
         this.stopChannel(_loc2_);
         _loc2_.stop();
      }
      
      private function setVolume(param1:Number) : void
      {
         var _loc2_:SoundChannel = null;
         this.st.volume = param1;
         for each(_loc2_ in this.scPlayingVec)
         {
            _loc2_.soundTransform = this.st;
         }
      }
   }
}

