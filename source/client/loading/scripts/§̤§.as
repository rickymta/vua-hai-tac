package
{
   import avm2.intrinsics.memory.lf64;
   import avm2.intrinsics.memory.li16;
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.sf32;
   import avm2.intrinsics.memory.sf64;
   import avm2.intrinsics.memory.si16;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.sxi1;
   import avm2.intrinsics.memory.sxi16;
   import flash.display.*;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.net.*;
   import flash.system.*;
   import flash.utils.*;
   import laan.smart.proxies.filesystem.*;
   
   [SWF(width="600",height="600",backgroundColor="#000000",frameRate="30")]
   public dynamic class §̤§ extends MovieClip
   {
      
      private static const §΋ǵ§:String = "_doswf_package.LoadingBarBase";
      
      private var uiSWFBytes:*;
      
      private var context#7:*;
      
      private var context#8:*;
      
      private var init#22:Boolean;
      
      private var init#23:uint;
      
      private var pieceLen#7:uint;
      
      private var pieceLen#24:uint;
      
      private var pieceLen#25:uint;
      
      private var loadSWF#27:*;
      
      private var enterFrameHandler#28:*;
      
      private var enterFrameHandler#29:*;
      
      public function §̤§()
      {
         super();
         if(Security.sandboxType != "application")
         {
            Security.allowDomain("*");
         }
         if(stage)
         {
            this.init#7();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this.init#7);
         }
      }
      
      private function init#7(param1:Event = null) : void
      {
         var _loc2_:* = null;
         _loc2_ = null;
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this.init#7);
         }
         this.context#7 = new LoaderContext(false,ApplicationDomain.currentDomain);
         if(this.context#7.hasOwnProperty("allowLoadBytesCodeExecution"))
         {
            Object(this.context#7).allowLoadBytesCodeExecution = true;
         }
         this.context#7.hasOwnProperty("parameters"); //unpopped
         DisplayObject.prototype["@doswf__s"] = stage;
         DisplayObject.prototype.setPropertyIsEnumerable("@doswf__s",false);
         LoaderInfo.prototype["@doswf__u"] = stage.loaderInfo.url;
         LoaderInfo.prototype.setPropertyIsEnumerable("@doswf__u",false);
         LoaderInfo.prototype["@doswf__p"] = stage.loaderInfo.parameters;
         LoaderInfo.prototype.setPropertyIsEnumerable("@doswf__p",false);
         if(ApplicationDomain.currentDomain.hasDefinition(§΋ǵ§))
         {
            _loc2_ = ApplicationDomain.currentDomain.getDefinition(§΋ǵ§) as Class;
            this.context#8 = new _loc2_() as DisplayObject;
            addChild(this.context#8);
            stop();
            addEventListener(Event.ENTER_FRAME,this.enterFrameHandler#7);
         }
         else
         {
            this.loadSWF#7();
         }
      }
      
      private function loadSWF#7() : void
      {
         var _loc8_:* = null;
         var _loc7_:* = null;
         var _loc6_:* = null;
         var _loc5_:* = null;
         var _loc4_:* = null;
         var _loc3_:* = null;
         var _loc2_:* = null;
         var _loc1_:* = null;
         _loc7_ = 0;
         _loc1_ = new §΋Ǵ§();
         _loc1_.endian = Endian.LITTLE_ENDIAN;
         _loc1_.position = 0;
         this.pieceLen#7 = _loc1_.readUnsignedByte() - 1;
         this.init#23 = _loc1_.readUnsignedByte() - 5;
         this.pieceLen#24 = _loc1_.readUnsignedInt() - 7;
         this.pieceLen#25 = _loc1_.readUnsignedInt() - 3;
         _loc2_ = new ByteArray();
         _loc2_.writeBytes(_loc1_,_loc1_.length - this.pieceLen#25,this.pieceLen#25);
         _loc3_ = 0;
         do
         {
            _loc7_ = 0;
            while(true)
            {
               if(_loc7_ >= this.pieceLen#7)
               {
                  break;
               }
               _loc2_[_loc3_] ^= this.init#23;
               _loc3_++;
               if(_loc3_ >= this.pieceLen#25)
               {
                  break;
               }
               _loc7_ += 7;
            }
         }
         while(_loc3_ += this.pieceLen#24, _loc3_ < this.pieceLen#25);
         _loc2_.uncompress();
         _loc2_.endian = Endian.LITTLE_ENDIAN;
         _loc2_.position = 0;
         if(_loc2_.readBoolean())
         {
            this.enterFrameHandler#26(_loc2_);
         }
         this.init#22 = _loc2_.readBoolean();
         _loc4_ = _loc2_.readUnsignedInt();
         _loc5_ = new ByteArray();
         _loc2_.readBytes(_loc5_,0,_loc4_);
         this.uiSWFBytes = new ByteArray();
         _loc2_.readBytes(this.uiSWFBytes);
         _loc6_ = new Loader();
         _loc6_.contentLoaderInfo.addEventListener(Event.INIT,this.loaderEventsHandler);
         _loc6_.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.loaderEventsHandler);
         _loc6_[String(String(_loc6_).split(/[\s\]]+/g)[1]).toLocaleLowerCase().substr(0,-2) + "Bytes"](_loc5_,this.context#7);
      }
      
      private function loaderEventsHandler(param1:Event) : void
      {
         var _loc7_:* = null;
         var _loc6_:* = null;
         var _loc5_:* = null;
         var _loc4_:* = null;
         var _loc3_:* = null;
         var _loc2_:* = null;
         _loc4_ = null;
         _loc5_ = 0;
         _loc6_ = undefined;
         if(param1 is ProgressEvent)
         {
            this.loadSWF#27 = param1 as ProgressEvent;
            return;
         }
         _loc2_ = param1.target as LoaderInfo;
         _loc2_.removeEventListener(Event.INIT,this.loaderEventsHandler);
         _loc2_.removeEventListener(ProgressEvent.PROGRESS,this.loaderEventsHandler);
         _loc3_ = _loc2_.loader;
         if(this.uiSWFBytes)
         {
            _loc3_ = new Loader();
            _loc3_.contentLoaderInfo.addEventListener(Event.INIT,this.loaderEventsHandler);
            _loc3_.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.loaderEventsHandler);
            _loc3_[String(String(_loc3_).split(/[\s\]]+/g)[1]).toLocaleLowerCase().substr(0,-2) + "Bytes"](this.uiSWFBytes,this.context#7);
            this.uiSWFBytes = null;
            return;
         }
         if(parent is Stage)
         {
            if(this.init#22)
            {
               parent.addChildAt(_loc3_.content,0);
               parent.removeChild(this);
            }
            else
            {
               addChild(_loc3_);
            }
         }
         else if(this.init#22)
         {
            addChildAt(_loc3_.content,0);
         }
         else
         {
            addChildAt(_loc3_,0);
         }
         if(Boolean(this.init#22) && Boolean(this.loadSWF#27))
         {
            _loc4_ = _loc2_.content as DisplayObjectContainer;
            if(_loc4_.hasOwnProperty("@doswf__lph"))
            {
               Object(_loc4_)["@doswf__lph"](this.loadSWF#27);
            }
            else
            {
               _loc5_ = 0;
               while(_loc5_ < _loc4_.numChildren)
               {
                  _loc6_ = _loc4_.getChildAt(_loc5_);
                  if(_loc6_.hasOwnProperty("@doswf__lph"))
                  {
                     _loc6_["@doswf__lph"](this.loadSWF#27);
                     break;
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      private function enterFrameHandler#7(param1:Event) : void
      {
         var _loc2_:* = null;
         _loc2_ = loaderInfo.bytesLoaded / loaderInfo.bytesTotal;
         Object(this.context#8).setProgress(this,_loc2_);
         if(_loc2_ == 1)
         {
            removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler#7);
            removeChild(this.context#8);
            gotoAndStop(2);
            this.loadSWF#7();
         }
      }
      
      private function enterFrameHandler#26(param1:ByteArray) : void
      {
         var _loc4_:* = null;
         var _loc3_:* = null;
         var _loc2_:* = null;
         this.enterFrameHandler#28 = [];
         _loc2_ = param1.readUnsignedInt();
         _loc3_ = param1.readUnsignedInt();
         _loc4_ = new ByteArray();
         param1.readBytes(_loc4_,0,_loc3_);
         this.enterFrameHandler#29 = new ByteArray();
         this.enterFrameHandler#29.endian = Endian.LITTLE_ENDIAN;
         this.enterFrameHandler#28 = [_loc2_,_loc4_];
         addEventListener(Event.ENTER_FRAME,this.enterFrameHandler#30);
         this.enterFrameHandler#30(null);
      }
      
      private function enterFrameHandler#30(param1:Event) : void
      {
         var _loc7_:* = null;
         var _loc6_:* = null;
         var _loc5_:* = null;
         var _loc4_:* = null;
         var _loc3_:* = null;
         var _loc2_:* = null;
         _loc5_ = null;
         _loc6_ = null;
         _loc7_ = 0;
         _loc2_ = uint(this.enterFrameHandler#28[0]);
         _loc3_ = this.enterFrameHandler#28[1];
         _loc4_ = 3;
         while(_loc4_-- > 0)
         {
            _loc5_ = new ByteArray();
            _loc5_.writeBytes(_loc3_);
            _loc5_.position = _loc5_.length;
            _loc5_.endian = Endian.LITTLE_ENDIAN;
            _loc6_ = new ByteArray();
            _loc7_ = uint(Math.random() * Math.min(_loc2_,2 * 1024 * 1024));
            while(_loc6_.length < _loc7_)
            {
               _loc6_.writeBytes(_loc3_,Math.random() * _loc3_.length / 3);
            }
            _loc6_.length = _loc7_;
            if(_loc6_.length >= 63)
            {
               _loc5_.writeShort(87 << 6 | 0x3F);
               _loc5_.writeUnsignedInt(_loc6_.length);
            }
            else
            {
               _loc5_.writeShort(87 << 6 | _loc6_.length);
            }
            _loc5_.writeBytes(_loc6_);
            _loc5_.writeShort(1 << 6);
            _loc5_.writeShort(0);
            _loc5_.position = 4;
            _loc5_.writeUnsignedInt(_loc5_.length);
            this.enterFrameHandler#29.writeBytes(_loc5_);
            if(this.enterFrameHandler#29.length > 30 * 1024 * 1024)
            {
               removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler#30);
               break;
            }
         }
      }
   }
}

