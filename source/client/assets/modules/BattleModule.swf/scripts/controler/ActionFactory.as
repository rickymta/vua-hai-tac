package controler
{
   import battleConfig.BattleConfiger;
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADTList;
   import controler.animation.baseAction.BaseActionForRageChange;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.AbActionRunner;
   import controler.animation.control.RunOneByOne;
   import controler.animation.control.RunOneByOneIndeed;
   import controler.animation.control.RunOneByOneStrick;
   import controler.parser.BaseAttackParse;
   import controler.parser.BaseDefenseParse;
   import controler.parser.BuffParse;
   import controler.parser.EletricParser;
   import controler.parser.SpeacialSkillParser;
   import controler.parser.skill.BattleSkillPlayOrderParser;
   import flash.events.EventDispatcher;
   import game.data.skill.SkillAndBuffXMLManager;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public final class ActionFactory extends EventDispatcher
   {
      
      private static var _instance:ActionFactory;
      
      public static const PHYSICAL_SLILL:uint = 5;
      
      public static const KILL:uint = 2;
      
      public static const FIX_RANGE:uint = 3;
      
      public static const REMOTE:uint = 4;
      
      public static const REMOTE_FIX:uint = 5;
      
      public static const SAME_LINE_ARMY_FIX:uint = 6;
      
      public static const REMOTE_FEET:uint = 7;
      
      private static var BUFFSKILL_SINGLE:uint = 99999;
      
      private static var BUFFSKILL_MULIT_SAME_TINE:uint = 99998;
      
      private static var MULITY_SAME_TIME:uint = 1;
      
      private static var MULITY_SAME_TIME_WITH_ONE_MAGIC:uint = 2;
      
      private static var MULITY_ONE_BY_ONE:uint = 3;
      
      private static var FIXED_LINE_RANGE:uint = 4;
      
      private static var FIXED_ROW_RANGE:uint = 5;
      
      private static var FIXED_RANGE:uint = 6;
      
      private static var FIXED_CROSS_RANGE:uint = 7;
      
      private static var FIXED_MULITY_LINE_RANGE:uint = 9;
      
      private static var COMPOSE_MULITY_TIME:uint = 10;
      
      public static const BUFF_BEFOR_ACTION:uint = 1;
      
      public static const BUFF_WHEN_ACTION:uint = 2;
      
      public static const BUFF_AFTER_ACTION:uint = 3;
      
      private var _attadt:AttackADT;
      
      private var _defenseadt:DefenseADTList;
      
      private var _playOder:BattleSkillPlayOrderParser;
      
      public function ActionFactory()
      {
         super();
      }
      
      public static function get instance() : ActionFactory
      {
         if(!_instance)
         {
            _instance = new ActionFactory();
         }
         return _instance;
      }
      
      public function generateActions(param1:AttackADT, param2:DefenseADTList) : IAction
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:String = null;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:Array = null;
         var _loc16_:Array = null;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:uint = 0;
         var _loc20_:RunOneByOneStrick = null;
         var _loc21_:RunOneByOneStrick = null;
         var _loc22_:uint = 0;
         var _loc23_:uint = 0;
         var _loc24_:AttackADT = null;
         var _loc25_:RunOneByOne = null;
         var _loc26_:BaseActionForRageChange = null;
         var _loc27_:AttackADT = null;
         this._attadt = param1;
         this._defenseadt = param2;
         var _loc3_:RunOneByOneIndeed = new RunOneByOneIndeed();
         var _loc4_:RunOneByOne = new RunOneByOne();
         var _loc9_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc10_:Boolean = BattleConfiger.getInstance().isRowRageSkill(param1.skillID);
         var _loc11_:Boolean = Boolean(SkillAndBuffXMLManager.isLinkEletric(param1.skillID));
         var _loc12_:Boolean = SkillAndBuffXMLManager.indexSkillActionPotion(param1.skillID) == 9;
         if(_loc9_)
         {
            _loc8_ = SourceManager.instance.getRoleActionName("attacks",_loc9_.materialName);
            _loc7_ = SourceManager.instance.isMulityKeyAnimation(_loc8_);
         }
         if(!param2.hasComplexSkill)
         {
            if(_loc11_)
            {
               return EletricParser.getEletricActions(param1,param2);
            }
            _loc5_ = BattleConfiger.getInstance().isRageSkill(param1.skillID);
            _loc6_ = BattleConfiger.getInstance().isMulityAttackRageSkill(param1.skillID);
            if(_loc5_ && _loc6_ && !_loc12_ || !_loc5_ && _loc7_ && param1.hasSkill && !_loc12_)
            {
               _loc3_ = SpeacialSkillParser.getOneEffectAttackOneTargetMulityTimesActions(param1,param2);
            }
            else if(_loc5_ && _loc10_)
            {
               _loc3_ = SpeacialSkillParser.getRageSkillRowAttackAction(param1,param2);
            }
            else if(_loc12_)
            {
               _loc3_ = SpeacialSkillParser.getOneEffectAttackOneTargetMulityTimesRemoteActions(param1,param2);
            }
            else
            {
               _loc3_.pushOneCommand(BuffParse.generateTypeAllBuffCommands(param1,param2,1));
               if(Boolean(param1) && Boolean(param1.hasSkill) && param1.round != 0)
               {
                  BaseAttackParse.generateAttackCommand(param1,_loc4_,null,this._defenseadt);
               }
               BaseDefenseParse.generateDefenseCommand(param1,param2,_loc4_);
               _loc3_.pushOneCommand(_loc4_);
               _loc3_.pushOneCommand(BuffParse.generateTypeAllBuffCommands(param1,param2,3));
            }
         }
         else
         {
            if(_loc11_)
            {
               return EletricParser.getEletricComplexActions(param1,param2);
            }
            _loc13_ = this._defenseadt.getAllChildrenSkillList();
            _loc14_ = int(_loc13_.length);
            _loc15_ = [];
            _loc16_ = [];
            _loc9_ = PlayerListModel.instance.indexPlayer(param1.actorID);
            _loc17_ = 0;
            while(_loc17_ < _loc14_)
            {
               _loc18_ = int(_loc13_[_loc17_]);
               _loc6_ = BattleConfiger.getInstance().isMulityAttackRageSkill(_loc18_);
               if(_loc9_)
               {
                  _loc8_ = SourceManager.instance.getRoleActionName("attacks",_loc9_.materialName);
                  _loc7_ = SourceManager.instance.isMulityKeyAnimation(_loc8_);
               }
               if(_loc7_ || _loc6_)
               {
                  _loc15_.push(_loc18_);
               }
               _loc10_ = BattleConfiger.getInstance().isRowRageSkill(_loc18_);
               if(_loc10_)
               {
                  _loc16_.push(_loc18_);
               }
               _loc17_++;
            }
            if(_loc15_.length > 0)
            {
               if(!this._defenseadt.subDenfseCommand)
               {
                  Config.clientDebug && PopUpCenter.alertWin("ActionFactory @line 289->前台问题->" + "复合技能中包含多个多段攻击::bug id : 2012-2-3 10:52:57");
                  throw new Error("复合技能中包含多个多段攻击::bug id : 2012-2-3 10:52:57");
               }
               _loc3_ = SpeacialSkillParser.getComplexSkillMulityActions(param1,param2,_loc15_[0]);
            }
            else if(_loc16_.length > 0)
            {
               _loc3_ = SpeacialSkillParser.getComplexSkillRowRageActions(param1,param2,_loc15_[0]);
            }
            else if(_loc12_)
            {
               _loc3_ = SpeacialSkillParser.getComplexSkillMulityRemoteActions(param1,param2,_loc15_[0]);
            }
            else
            {
               _loc19_ = this._defenseadt.subDenfseCommand.length;
               _loc20_ = new RunOneByOneStrick();
               _loc21_ = new RunOneByOneStrick();
               _loc4_.pushOneCommand(BuffParse.generateTypeAllBuffCommands(param1,param2,1));
               if(param1.hasSkill)
               {
                  BaseAttackParse.generateAttackCommand(param1,_loc4_,_loc20_,param2);
               }
               BaseDefenseParse.generateDefenseCommand(param1,param2,_loc21_);
               _loc20_.pushOneCommand(_loc21_);
               _loc22_ = 0;
               while(_loc22_ < _loc19_)
               {
                  _loc24_ = new AttackADT();
                  _loc24_.attackData = this._defenseadt.subDenfseCommand[_loc22_].data;
                  _loc25_ = new RunOneByOne();
                  BaseDefenseParse.generateDefenseCommand(_loc24_,this._defenseadt.subDenfseCommand[_loc22_],_loc25_);
                  _loc20_.pushOneCommand(_loc25_);
                  if(Boolean(param1) && param1.rage != 0)
                  {
                     _loc26_ = new BaseActionForRageChange();
                     !_loc26_ && (_loc26_);
                     _loc26_.pushRageData(param1.actorID,param1.rage);
                     param1.resetRage();
                  }
                  if(_loc26_)
                  {
                     _loc3_.pushOneCommand(_loc26_);
                  }
                  _loc22_++;
               }
               _loc3_.pushOneCommand(_loc4_);
               _loc3_.pushOneCommand(BuffParse.generateTypeAllBuffCommands(param1,param2,3));
               _loc23_ = 0;
               while(_loc23_ < _loc19_)
               {
                  _loc27_ = new AttackADT();
                  _loc27_.attackData = this._defenseadt.subDenfseCommand[_loc23_].data;
                  _loc3_.pushOneCommand(BuffParse.generateTypeAllBuffCommands(_loc27_,this._defenseadt.subDenfseCommand[_loc23_],1));
                  _loc3_.pushOneCommand(BuffParse.generateTypeAllBuffCommands(_loc27_,this._defenseadt.subDenfseCommand[_loc23_],3));
                  _loc23_++;
               }
            }
         }
         return _loc3_;
      }
      
      public function generateDefenseCommand(param1:DefenseADTList, param2:AbActionRunner) : void
      {
         var _loc3_:uint = 0;
         var _loc4_:String = null;
         if(this._attadt.hasSkill)
         {
            _loc3_ = this._attadt.skillID;
            this._playOder = new BattleSkillPlayOrderParser();
            _loc4_ = SkillAndBuffXMLManager.indexSkillPlayCommand(_loc3_);
            this._playOder.fakeAnimation(this._attadt,this._defenseadt,_loc4_);
            param2.pushOneCommand(this._playOder.result);
         }
      }
   }
}

