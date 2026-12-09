package application.view.window
{
   import application.view.components.PropertyADT;
   import application.view.components.PropertySetterForQuick;
   import battleConfig.BattleNotificationsNames;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   
   public class BattleConfigQuicklyWindow extends AbstractWindow
   {
      
      private var list:List;
      
      private var xml:XML;
      
      private var box1:UIBox = new UIBox();
      
      private var box2:UIBox;
      
      private var _sendButton:Button;
      
      private var _label:Label;
      
      private var _propertyList:Vector.<PropertyADT> = new Vector.<PropertyADT>();
      
      private var _dataUIList:Vector.<PropertySetterForQuick> = new Vector.<PropertySetterForQuick>();
      
      private var nameTransform:Object = {
         "hp":"hp",
         "strength":"strength",
         "intelligence":"intelligence",
         "agile":"agile",
         "无":"currRage",
         "无":"maxRage",
         "pryRatio":"parry",
         "ftlAtkRatio":"fatal",
         "absoluteDefend":"absoluteDefend",
         "absoluteDamage":"absoluteAttack",
         "phyAttack":"physicalAttackBase",
         "无":"physicalAttackAddition",
         "phyFDmgRatio":"physicalAttackRatio",
         "phyDefend":"physicalDefendBase",
         "无":"physicalDefendAddition",
         "mgcAttack":"magicAttackBase",
         "无":"magicAttackAddition",
         "mgcFDmgRatio":"magicAttackRatio",
         "mgcDefend":"magicDefendBase",
         "无":"magicDefendAddition",
         "phyFEptRatio":"physicalDamageIgnoreRatio",
         "killFEptRatio":"killDamageIgnoreRatio",
         "mgcFEptRatio":"magicDamageIgnoreRatio",
         "killAttack":"killAttackBase",
         "无":"killAttackAddition",
         "killFDmgRatio":"killAttackRatio",
         "killDefend":"killDefendBase",
         "无":"killDefendAddition",
         "无":"waterAttackAddition",
         "无":"fireAttackAddition",
         "无":"thunderAttackAddition",
         "无":"windAttackAddition",
         "wtrResistance":"waterDefendBase",
         "fireResistance":"fireDefendBase",
         "thdResistance":"thunderDefendBase",
         "windResistance":"windDefendBase",
         "wtrAttack":"waterAttackBase",
         "fireAttack":"fireAttackBase",
         "thdAttack":"thunderAttackBase",
         "windAttack":"windAttackBase",
         "normalAtk":"attackSkill",
         "无":"arrSkill",
         "parryID":"parrySkill",
         "rageAtkSkill":"rageSkill",
         "charmID":"charmSkill",
         "choasID":"chaosSkill",
         "hitRatingRatio":"hit",
         "dgeRatio":"dodge",
         "rageGetBase":"rageBase",
         "rageGetRatio":"rageRatio",
         "rageGetAmend":"rageAmend",
         "immuneBufferID":"arrImmunedEffect"
      };
      
      private var teamA:Array;
      
      private var teamB:Array;
      
      public function BattleConfigQuicklyWindow()
      {
         this.box1.y = 24;
         this.addChild(this.box1);
         this.box1.styleToRow(3);
         this.box2 = new UIBox();
         this.box2.x = 450;
         this.box2.y = 24;
         this.addChild(this.box2);
         this.box2.styleToRow(3);
         super();
      }
      
      override public function show() : void
      {
         this.getDefaultData();
         this.addUI();
         this.graphics.beginFill(16777215,0.5);
         this.graphics.drawRect(0,0,1000,200);
         this.graphics.endFill();
      }
      
      public function getDefaultData() : void
      {
         var _loc3_:PropertyADT = null;
         var _loc1_:Array = [];
         _loc1_.push({
            "nickName":"位置6模型id:",
            "name":"team1_modelid7",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置7模型id:",
            "name":"team1_modelid8",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置8模型id:",
            "name":"team1_modelid9",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置3模型id:",
            "name":"team1_modelid4",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置4模型id:",
            "name":"team1_modelid5",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置5模型id:",
            "name":"team1_modelid6",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置0模型id:",
            "name":"team1_modelid1",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置1模型id:",
            "name":"team1_modelid2",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置2模型id:",
            "name":"team1_modelid3",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置0模型id:",
            "name":"team2_modelid1",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置1模型id:",
            "name":"team2_modelid2",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置2模型id:",
            "name":"team2_modelid3",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置3模型id:",
            "name":"team2_modelid4",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置4模型id:",
            "name":"team2_modelid5",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置5模型id:",
            "name":"team2_modelid6",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置6模型id:",
            "name":"team2_modelid7",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置7模型id:",
            "name":"team2_modelid8",
            "defaultValue":[0],
            "showType":"input"
         });
         _loc1_.push({
            "nickName":"位置8模型id:",
            "name":"team2_modelid9",
            "defaultValue":[0],
            "showType":"input"
         });
         this._propertyList = new Vector.<PropertyADT>();
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = new PropertyADT(_loc1_[_loc2_]);
            this._propertyList.push(_loc3_);
            _loc2_++;
         }
      }
      
      private function addUI() : void
      {
         var _loc4_:PropertyADT = null;
         var _loc5_:PropertySetterForQuick = null;
         var _loc1_:int = int(this._propertyList.length);
         var _loc2_:* = 8;
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc4_ = this._propertyList[_loc3_];
            _loc5_ = new PropertySetterForQuick(_loc4_.propertyTextName,_loc4_.propertyName,_loc4_.defaultValue,_loc4_,40);
            _loc5_.hid = 10000000 + _loc3_ + 1;
            _loc2_ = int(_loc4_.propertyName.charAt(_loc4_.propertyName.length - 1));
            _loc2_--;
            _loc5_.position = _loc2_;
            if(_loc3_ <= 8)
            {
               this.box1.addChild(_loc5_);
            }
            else
            {
               this.box2.addChild(_loc5_);
            }
            this._dataUIList.push(_loc5_);
            _loc3_++;
         }
         this._sendButton = new Button("发送指令");
         this.addChild(this._sendButton);
         this._sendButton.x = 550;
         this._sendButton.y = 154;
         this._sendButton.addEventListener(MouseEvent.CLICK,this.onClickSend);
         this._label = new Label("快速配置");
         this.addChild(this._label);
         this._label.x = 450;
         this._label.y = 0;
      }
      
      private function getNetData(param1:uint, param2:String, param3:uint) : Object
      {
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc4_:Object = {};
         _loc4_.hid = param1;
         _loc4_.htid = param2;
         _loc4_.maxHp = 10000;
         _loc4_.strength = 1;
         _loc4_.intelligence = 1;
         _loc4_.agile = 1;
         _loc4_.currRage = 0;
         _loc4_.maxRage = 999;
         _loc4_.parry = 10000;
         _loc4_.fatal = 1;
         _loc4_.absoluteDefend = 1;
         _loc4_.absoluteAttack = 1;
         _loc4_.physicalAttackBase = 200;
         _loc4_.physicalAttackAddition = 1;
         _loc4_.physicalAttackRatio = 10000;
         _loc4_.physicalDefendBase = 100;
         _loc4_.physicalDefendAddition = 1;
         _loc4_.magicAttackBase = 200;
         _loc4_.magicAttackAddition = 1;
         _loc4_.magicAttackRatio = 10000;
         _loc4_.magicDefendBase = 100;
         _loc4_.magicDefendAddition = 1;
         _loc4_.physicalDamageIgnoreRatio = 0;
         _loc4_.killDamageIgnoreRatio = 0;
         _loc4_.magicDamageIgnoreRatio = 0;
         _loc4_.killAttackBase = 200;
         _loc4_.killAttackAddition = 1;
         _loc4_.killAttackRatio = 10000;
         _loc4_.killDefendBase = 100;
         _loc4_.killDefendAddition = 1;
         _loc4_.waterAttackAddition = 1;
         _loc4_.fireAttackAddition = 1;
         _loc4_.thunderAttackAddition = 1;
         _loc4_.windAttackAddition = 1;
         _loc4_.waterDefendBase = 1;
         _loc4_.fireDefendBase = 1;
         _loc4_.thunderDefendBase = 1;
         _loc4_.windDefendBase = 1;
         _loc4_.waterAttackBase = 1;
         _loc4_.fireAttackBase = 1;
         _loc4_.thunderAttackBase = 1;
         _loc4_.windAttackBase = 1;
         _loc4_.attackSkill = 1;
         _loc4_.arrSkill = [];
         _loc4_.rageSkill = 60;
         _loc4_.hit = 10000;
         _loc4_.dodge = 500;
         _loc4_.rageBase = 0;
         _loc4_.rageRatio = 0;
         _loc4_.rageAmend = 0;
         _loc4_.position = param3;
         var _loc5_:XML = HeroDataUtil.map[param2] as XML;
         var _loc6_:Object = this.getHeroConfigData(param2);
         var _loc7_:uint = 0;
         for(_loc8_ in _loc6_)
         {
            _loc9_ = this.nameTransform[_loc8_];
            if(_loc8_ != "parryID" && _loc8_ != "charmID" && _loc8_ != "choasID")
            {
               if(_loc9_ != null && _loc6_[_loc8_] != null && _loc6_[_loc8_] != "" && _loc6_[_loc8_] != "0" && _loc6_[_loc8_] != "-1" && _loc4_[_loc9_] != null)
               {
                  _loc4_[_loc9_] = int(_loc6_[_loc8_]);
                  _loc7_++;
               }
            }
            else if(_loc9_ != null && _loc6_[_loc8_] != null && _loc6_[_loc8_] != "" && _loc6_[_loc8_] != "0" && _loc6_[_loc8_] != "-1")
            {
               _loc4_[_loc9_] = _loc6_[_loc8_];
            }
         }
         return _loc4_;
      }
      
      private function getHeroConfigData(param1:String) : Object
      {
         var _loc5_:String = null;
         var _loc2_:XML = HeroDataUtil.map[param1] as XML;
         var _loc3_:Object = {};
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.attributes().length())
         {
            _loc5_ = _loc2_.@*[_loc4_].name();
            _loc3_[_loc5_] = _loc2_.@*[_loc4_].toString();
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function onClickSend(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:XML = null;
         var _loc10_:Object = null;
         param1.stopImmediatePropagation();
         this.teamA = [];
         this.teamB = [];
         var _loc2_:int = int(this._dataUIList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this._dataUIList[_loc3_].saveADT();
            _loc7_ = this._dataUIList[_loc3_].adt.defaultValue as String;
            _loc7_ = _loc7_.toUpperCase();
            if(_loc7_ != null && _loc7_.toString() != "" && _loc7_.toString() != "0")
            {
               _loc9_ = HeroDataUtil.map[_loc7_.toString()];
               if(_loc9_ == null)
               {
                  break;
               }
               _loc8_ = String(_loc9_.@atctionId);
               _loc5_ = int(this._dataUIList[_loc3_].hid);
               _loc6_ = int(this._dataUIList[_loc3_].position);
               _loc10_ = this.getNetData(_loc5_,_loc7_,_loc6_);
               if(this._dataUIList[_loc3_].propertyName.indexOf("team1") >= 0)
               {
                  this.teamA.push(_loc10_);
               }
               else
               {
                  this.teamB.push(_loc10_);
               }
            }
            _loc3_++;
         }
         if(!BabelTimeSocket.getInstance().connected())
         {
            BabelTimeSocket.getInstance().addEventListener(Event.CONNECT,this.onConnectHandle);
            BabelTimeSocket.getInstance().connect("192.168.2.100",7777);
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage("battle.test",new SocketCallback(BattleNotificationsNames.HANDLE_BATTLE_DATA),this.teamA,this.teamB);
         }
      }
      
      private function onConnectHandle(param1:*) : void
      {
         BabelTimeSocket.getInstance().removeEventListener(Event.CONNECT,this.onConnectHandle);
         BabelTimeSocket.getInstance().sendMessage("battle.test",new SocketCallback(BattleNotificationsNames.HANDLE_BATTLE_DATA),this.teamA,this.teamB);
      }
   }
}

