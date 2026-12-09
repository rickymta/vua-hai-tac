package game.net
{
   import cmodule.encrypt.CLibInit;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.Socket;
   import flash.system.System;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Endian;
   import flash.utils.getTimer;
   import game.manager.LoggerManager;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.ObjectUtil;
   import util.Globalization;
   import util.time.ITimeManager;
   import util.time.TimeManager;
   
   public class BabelTimeSocket implements IEventDispatcher
   {
      
      private static const TOKEN_HISTORY_LENGTH:int = 10;
      
      public static const SOCKET_NORMAL:String = "SOCKET_NORMAL";
      
      public static const SOCKET_GENERAL_CARD:String = "SOCKET_GENERAL_CARD";
      
      public static const SOCKET_GENERAL_BOAT_CHALLENGE:String = "SOCKET_GENERAL_BOAT_CHALLENGE";
      
      public static const SOCKET_GENERAL_PIRATE_ARENA:String = "SOCKET_GENERAL_PIRATE_ARENA";
      
      public static const SOCKET_PEAK_KINGFIGHT:String = "SOCKET_PEAK_KINGFIGHT";
      
      private static const HEAD_LENGTH:uint = 8;
      
      private static const BODY_LENGTH:uint = 4;
      
      private static const ENCRYPT_LENGTH:uint = 16;
      
      private static const STATUS_PARSEHEAD:String = "statusparsehead";
      
      private static const STATUS_PARSEBODY:String = "statusparsebody";
      
      private static const STATUS_PARSEENCRYPT:String = "statusparseencrypt";
      
      private static var instance:Object = {};
      
      public var onCloseCallback:Function;
      
      private var token:String = "0";
      
      private var _tokenHistory:Array = [];
      
      private var _eventDispatcher:IEventDispatcher;
      
      private var _socket:Socket;
      
      private var _logger:LoggerManager;
      
      private var _currentParseStatus:String;
      
      private var _useEncrypt:Boolean;
      
      private var _bodySize:uint = 0;
      
      private var _callbackParamDic:Dictionary;
      
      private var lib:Object = new CLibInit().init();
      
      private var _serverDebug:Boolean = true;
      
      private const DEBUG_SERVER:int = 2;
      
      private const REALESE_SERVER:int = 1;
      
      private var _bodyEncrypt:int;
      
      private var _bodyCompressed:Boolean;
      
      private var _logDate:Date;
      
      private var _timeManager:ITimeManager;
      
      private var _useOldProtocol:Boolean;
      
      private var _host:String;
      
      private var _port:int;
      
      public function BabelTimeSocket(param1:Singleton, param2:String)
      {
         super();
         if(param1 == null)
         {
            throw new Error("Singleton error");
         }
         if(instance[param2])
         {
            throw new Error("Singleton error");
         }
         this.initEventDispatcher();
         if(LoggerManager.isRun)
         {
            this._timeManager = TimeManager.getInstance();
            this._logDate = new Date();
            this.initLogger();
         }
         this.initCallback();
         this.initSocket();
         this.initStatus();
      }
      
      public static function getInstance(param1:String = "SOCKET_NORMAL") : BabelTimeSocket
      {
         instance[param1] = instance[param1] || new BabelTimeSocket(new Singleton(),param1);
         return instance[param1];
      }
      
      private function setTokensTocopyClip() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:String = "";
         for each(_loc2_ in this._tokenHistory)
         {
            if(!_loc1_ == "")
            {
               _loc1_ += "\n";
            }
            _loc1_ += "method:" + _loc2_[0] + ",\ttoken:" + _loc2_[1];
         }
         System.setClipboard(_loc1_);
      }
      
      public function get useEncrypt() : Boolean
      {
         return this._useEncrypt;
      }
      
      public function set useEncrypt(param1:Boolean) : void
      {
         this._useEncrypt = param1;
      }
      
      public function get serverDebug() : Boolean
      {
         return this._serverDebug;
      }
      
      public function set serverDebug(param1:Boolean) : void
      {
         this._serverDebug = param1;
      }
      
      public function get amfType() : uint
      {
         return this._socket.objectEncoding;
      }
      
      public function set amfType(param1:uint) : void
      {
         if(param1 != 0 && param1 != 3)
         {
            throw new Error("错误的AMF编码,只支持0或者3.");
         }
         this._socket.objectEncoding = param1;
      }
      
      public function get useable() : Boolean
      {
         return this.connected();
      }
      
      public function connected() : Boolean
      {
         return this._socket.connected;
      }
      
      private function initEventDispatcher() : void
      {
         this._eventDispatcher = new EventDispatcher(this);
      }
      
      private function initCallback() : void
      {
         this._callbackParamDic = new Dictionary();
      }
      
      private function initStatus() : void
      {
         this._currentParseStatus = STATUS_PARSEHEAD;
      }
      
      private function initSocket() : void
      {
         this._socket = new Socket();
         this._socket.endian = Endian.BIG_ENDIAN;
         this._socket.addEventListener(Event.CLOSE,this.onClose);
         this._socket.addEventListener(Event.CONNECT,this.onConnect);
         this._socket.addEventListener(IOErrorEvent.IO_ERROR,this.onError);
         this._socket.addEventListener(ProgressEvent.SOCKET_DATA,this.onData);
         this._socket.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(!param1.ctrlKey || !param1.shiftKey || !param1.altKey)
         {
            return;
         }
         switch(param1.keyCode)
         {
            case 65:
               this.setTokensTocopyClip();
         }
      }
      
      private function initLogger() : void
      {
         this._logger = LoggerManager.instance();
      }
      
      public function connect(param1:String, param2:int) : void
      {
         LoggerManager.isRun && this._logger.debug("尝试连接" + param1 + ":" + param2);
         if(this._socket.connected)
         {
            LoggerManager.isRun && this._logger.error("socket在已经连接的状态下尝试重复连接");
         }
         else
         {
            this._host = param1;
            this._port = param2;
            this._socket.connect(param1,param2);
         }
      }
      
      public function reConnect() : void
      {
         this.connect(this._host,this._port);
      }
      
      public function regCallback(param1:String, param2:Function, param3:Boolean = false) : void
      {
         this.addEventListener(param1,param2,false,0,param3);
         LoggerManager.isRun && this._logger.debug("注册回调事件:[" + param1 + "]");
      }
      
      public function removeCallback(param1:String, param2:Function) : void
      {
         if(this.hasEventListener(param1))
         {
            this.removeEventListener(param1,param2);
            LoggerManager.isRun && this._logger.debug("移除注册该回调事件:" + param1);
         }
         else
         {
            LoggerManager.isRun && this._logger.error("尚未注册该回调事件:" + param1);
         }
      }
      
      public function hasCallback(param1:String) : Boolean
      {
         return this.hasEventListener(param1);
      }
      
      public function close() : void
      {
         if(!this._socket.connected)
         {
            return;
         }
         this._socket.close();
         this.token = "0";
         this._tokenHistory = [];
         LoggerManager.isRun && this._logger.info("尝试关闭连接");
      }
      
      private function defaultOnClose(param1:Event) : void
      {
         LoggerManager.isRun && this._logger.info("连接关闭");
         PopUpCenter.alertWin(Globalization.getString("Globalization.400"),null,null,true);
         this.dispatchEvent(param1);
      }
      
      private function onClose(param1:Event) : void
      {
         var _loc2_:String = null;
         this.token = "0";
         if(this == instance[SOCKET_NORMAL])
         {
            for(_loc2_ in instance)
            {
               if(_loc2_ != SOCKET_NORMAL)
               {
                  BabelTimeSocket(instance[_loc2_]).close();
               }
            }
         }
         if(Boolean(this.onCloseCallback))
         {
            this.onCloseCallback(param1);
         }
         else
         {
            this.defaultOnClose(param1);
         }
      }
      
      private function onConnect(param1:Event) : void
      {
         LoggerManager.isRun && this._logger.info("连接建立");
         this.dispatchEvent(param1);
         Config.noTrace || Core.stg.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      private function onData(param1:ProgressEvent) : void
      {
         LoggerManager.isRun && this._logger.info("数据推送");
         this._socket.connected && this.parseData();
      }
      
      private function onParseTimer(param1:TimerEvent) : void
      {
         this.parseData();
      }
      
      // Ruffle patch: after login the server sends many replies at once, and they used to be
      // handled in one go (20+ s under Ruffle, "Page unresponsive"). Replies are now queued and
      // handled one by one, at most PARSE_BUDGET_MS per frame; the next message is only read
      // once the queue is empty, so the order of everything is exactly as before.
      private static const PARSE_BUDGET_MS:int = 50;

      private static var _ticker:Shape = new Shape();

      private var _queue:Array = [];

      private var _resumePending:Boolean = false;

      private var _yieldAt:int = 0;

      private var _yieldTick:Number = -1;

      // Browser task the current work started in, and when. Each reply arrives as its own
      // SOCKET_DATA event, and Ruffle may dispatch many of them in one browser task, so the
      // budget is counted per browser task, not per event.
      private var _taskTick:Number = -2;

      private var _taskStart:int = 0;

      // When it falls behind, Ruffle runs several frames back to back in one browser task, so a
      // frame after yielding may not have let the browser run at all. The Ruffle page exposes
      // window.__vhtTick(), a counter that only advances when the browser runs a task; a frame
      // that sees the same value is skipped. Without it, fall back to a minimum delay.
      private static const MIN_YIELD_MS:int = 12;

      private static function browserTick() : Number
      {
         var r:* = undefined;
         try
         {
            if(ExternalInterface.available)
            {
               r = ExternalInterface.call("__vhtTick");
               if(r != null)
               {
                  return Number(r);
               }
            }
         }
         catch(e:Error)
         {
         }
         return -1;
      }

      private function drainQueue(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         while(this._queue.length)
         {
            _loc2_ = this._queue.shift();
            this.handCallback(_loc2_[0],_loc2_[1]);
            if(this._queue.length && getTimer() - param1 > PARSE_BUDGET_MS)
            {
               return false;
            }
         }
         return true;
      }

      private function scheduleResume() : void
      {
         if(!this._resumePending)
         {
            this._resumePending = true;
            this._yieldAt = getTimer();
            this._yieldTick = browserTick();
            _ticker.addEventListener(Event.ENTER_FRAME,this.onResumeFrame);
         }
      }

      private function onResumeFrame(param1:Event) : void
      {
         if(this._yieldTick >= 0)
         {
            if(browserTick() == this._yieldTick)
            {
               return;
            }
         }
         else if(getTimer() - this._yieldAt < MIN_YIELD_MS)
         {
            return;
         }
         _ticker.removeEventListener(Event.ENTER_FRAME,this.onResumeFrame);
         this._resumePending = false;
         this.parseData();
      }

      private function parseData() : void
      {
         var _loc1_:Object = null;
         var _loc2_:ByteArray = null;
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         // A resume is already scheduled: Ruffle keeps firing SOCKET_DATA while unread bytes
         // remain, and handling it here would undo the yield.
         if(this._resumePending)
         {
            return;
         }
         _loc4_ = browserTick();
         if(_loc4_ < 0 || _loc4_ != this._taskTick)
         {
            this._taskTick = _loc4_;
            this._taskStart = getTimer();
         }
         else if(getTimer() - this._taskStart > PARSE_BUDGET_MS)
         {
            this.scheduleResume();
            return;
         }
         _loc3_ = this._taskStart;
         if(!this.drainQueue(_loc3_))
         {
            this.scheduleResume();
            return;
         }
         if(!this._socket.connected)
         {
            return;
         }
         while(this._socket.bytesAvailable)
         {
            switch(this._currentParseStatus)
            {
               case STATUS_PARSEHEAD:
                  if(this._socket.bytesAvailable < HEAD_LENGTH)
                  {
                     return;
                  }
                  this._bodySize = this._socket.readUnsignedInt();
                  this._bodyEncrypt = this._socket.readByte();
                  this._bodyCompressed = this._socket.readByte() != 0;
                  this._useOldProtocol = this._socket.readByte() == 0;
                  this._socket.readByte();
                  if(this._bodyEncrypt)
                  {
                     this._currentParseStatus = STATUS_PARSEENCRYPT;
                  }
                  else
                  {
                     this._currentParseStatus = STATUS_PARSEBODY;
                  }
                  break;
               case STATUS_PARSEENCRYPT:
                  if(this._socket.bytesAvailable < ENCRYPT_LENGTH)
                  {
                     return;
                  }
                  this._socket.readBytes(new ByteArray(),0,ENCRYPT_LENGTH);
                  this._currentParseStatus = STATUS_PARSEBODY;
                  break;
               case STATUS_PARSEBODY:
                  if(this._socket.bytesAvailable < this._bodySize)
                  {
                     return;
                  }
                  if(this._bodyCompressed)
                  {
                     _loc2_ = new ByteArray();
                     _loc2_.objectEncoding = this._socket.objectEncoding;
                     this._socket.readBytes(_loc2_,0,this._bodySize);
                     _loc2_.uncompress();
                     _loc1_ = _loc2_.readObject();
                  }
                  else
                  {
                     _loc1_ = this._socket.readObject();
                  }
                  this._bodySize = 0;
                  if(LoggerManager.isRun)
                  {
                     this._logDate.time = this._timeManager.getTime();
                     this._logger.info("接收时间:" + this._logDate);
                     this._logger.info("服务器:" + this._host + "端口：" + this._port);
                     this._logger.info("接收的原始数据:\n" + ObjectUtil.toString(_loc1_));
                  }
                  this._currentParseStatus = STATUS_PARSEHEAD;
                  this.handleResult(_loc1_,this._useOldProtocol);
                  if(!this.drainQueue(_loc3_) || getTimer() - _loc3_ > PARSE_BUDGET_MS && this._socket.bytesAvailable)
                  {
                     this.scheduleResume();
                     return;
                  }
                  break;
               default:
                  this._logger.fatal("错误的socket状态");
            }
         }
      }
      
      private function handleResult(param1:*, param2:Boolean = true) : void
      {
         var _loc4_:Array = null;
         var _loc5_:Object = null;
         param1.time && this.setSystemTime(param1.time * 1000);
         var _loc3_:String = this.token;
         param1.token && (this.token = param1.token);
         if(param2)
         {
            this._queue.push([param1,_loc3_]);
         }
         else
         {
            _loc4_ = param1.ret;
            for each(_loc5_ in _loc4_)
            {
               this._queue.push([_loc5_,_loc3_]);
            }
         }
      }
      
      private function handCallback(param1:Object, param2:String) : void
      {
         var _loc3_:* = undefined;
         var _loc5_:SocketDataEvent = null;
         var _loc6_:uint = 0;
         var _loc7_:int = 0;
         if(param1 is ByteArray)
         {
            _loc3_ = ByteArray(param1).readObject();
            ByteArray(param1).clear();
         }
         else
         {
            _loc3_ = param1;
         }
         if(_loc3_.err == "ping")
         {
            LoggerManager.isRun && this._logger.debug("后端心跳");
            return;
         }
         if(_loc3_.err != "ok")
         {
            Config.noToken || PopUpCenter.alertWin(_loc3_.err + "\ntoken = " + param2 + "\n点击ok将更详细信息复制到剪贴板",null,this.setTokensTocopyClip);
            return;
         }
         var _loc4_:String = _loc3_.callback.callbackName;
         if(this.hasEventListener(_loc4_))
         {
            _loc5_ = new SocketDataEvent(_loc4_);
            _loc5_.data = _loc3_.ret;
            if(_loc3_.callback.callbackParameID != null)
            {
               _loc6_ = uint(_loc3_.callback.callbackParameID);
               _loc5_.callbackParames = this._callbackParamDic[_loc6_];
               delete this._callbackParamDic[_loc6_];
            }
            _loc5_.error = _loc3_.err;
            if(LoggerManager.isRun)
            {
               this._logger.debug("接收数据:\n" + ObjectUtil.toString({
                  "callbackName":_loc5_.type,
                  "error":_loc5_.error,
                  "data":_loc5_.data,
                  "callbackParames":_loc5_.callbackParames
               }));
            }
            // Ruffle patch (diagnostics): report slow reply handlers; visible with ?debug=1.
            _loc7_ = getTimer();
            this.dispatchEvent(_loc5_);
            if(getTimer() - _loc7_ > 300)
            {
               trace("[vht] callback " + _loc4_ + " " + (getTimer() - _loc7_) + " ms");
            }
         }
         else if(this.isIgnoredCallbackType(_loc4_))
         {
            LoggerManager.isRun && this._logger.debug("忽略回调:" + _loc4_);
         }
         else
         {
            LoggerManager.isRun && this._logger.error("没有注册该回调:" + _loc4_);
         }
      }
      
      private function setSystemTime(param1:Number = 0) : void
      {
         if(param1 <= 0)
         {
            throw new Error("错误的系统时间:" + param1);
         }
         Object(TimeManager.getInstance()).setTime(param1);
      }
      
      private function onError(param1:IOErrorEvent) : void
      {
         LoggerManager.isRun && this._logger.error("ioError:" + param1.type);
         this.dispatchEvent(param1);
      }
      
      public function sendMessage(param1:String, param2:SocketCallback, ... rest) : void
      {
         var _loc6_:uint = 0;
         if(this.useable)
         {
            LoggerManager.isRun && this._logger.debug("连接可用");
         }
         else if(!this.connected())
         {
            PopUpCenter.alertWin(Globalization.getString("loginTips.1"));
            throw new Error("与服务器的连接尚未建立");
         }
         var _loc4_:ByteArray = new ByteArray();
         _loc4_.objectEncoding = this._socket.objectEncoding;
         _loc4_.endian = Endian.BIG_ENDIAN;
         var _loc5_:Object = {};
         _loc5_.method = param1;
         _loc5_.callback = {};
         _loc5_.callback.callbackName = param2.callbackName;
         _loc5_.type = this._serverDebug ? this.DEBUG_SERVER : this.REALESE_SERVER;
         _loc5_.token = this.token;
         Config.noToken || this.setToken(param1,this.token);
         if(param2.callbackParameters)
         {
            _loc6_ = this.getRandomCallbackParamID();
            _loc5_.callback.callbackParameID = _loc6_;
            this._callbackParamDic[_loc6_] = param2.callbackParameters;
         }
         _loc5_.args = rest;
         _loc4_.writeObject(_loc5_);
         this._socket.writeUnsignedInt(_loc4_.length);
         this._socket.writeBoolean(this._useEncrypt);
         this._socket.writeByte(0);
         this._socket.writeShort(0);
         if(this._useEncrypt)
         {
            this._socket.writeBytes(this.encrypt(_loc4_));
         }
         this._socket.writeBytes(_loc4_);
         _loc4_.clear();
         if(LoggerManager.isRun)
         {
            this._logDate.time = this._timeManager.getTime();
            this._logger.debug("发送时间:" + this._logDate);
            this._logger.debug("服务器:" + this._host + "端口号:" + this._port);
            this._logger.debug("发送数据:" + ObjectUtil.toString(_loc5_));
         }
         this._socket.flush();
      }
      
      private function getRandomCallbackParamID() : uint
      {
         var _loc1_:uint = uint.MAX_VALUE * Math.random();
         if(this._callbackParamDic[_loc1_])
         {
            return this.getRandomCallbackParamID();
         }
         return _loc1_;
      }
      
      private function setToken(param1:String, param2:String) : void
      {
         if(this._tokenHistory.length >= TOKEN_HISTORY_LENGTH)
         {
            this._tokenHistory.shift();
         }
         this._tokenHistory.push([param1,param2]);
      }
      
      private function encrypt(param1:ByteArray) : ByteArray
      {
         return this.lib.encrypty(param1);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         this._eventDispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         this._eventDispatcher.removeEventListener(param1,param2,param3);
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return this._eventDispatcher.dispatchEvent(param1);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return this._eventDispatcher.hasEventListener(param1);
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return this._eventDispatcher.willTrigger(param1);
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         LoggerManager.isRun && this._logger.error(param1.toString());
         this.dispatchEvent(param1);
      }
      
      private function isIgnoredCallbackType(param1:String) : Boolean
      {
         var _loc2_:Vector.<String> = Vector.<String>(["dummy",NetConst.RE_FORGE_GETREINFORCE_PROBABILITY]);
         return _loc2_.indexOf(param1) != -1;
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
