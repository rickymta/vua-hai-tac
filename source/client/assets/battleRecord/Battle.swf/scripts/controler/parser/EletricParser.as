package controler.parser
{
   import controler.BattleConstNames;
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.ADT.DefenseADTList;
   import controler.animation.baseAction.BaseActionForPlayLinkPositionAnimation;
   import controler.animation.baseAction.BaseActionForRageChange;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.AbActionRunner;
   import controler.animation.control.RunOneByOne;
   import controler.animation.control.RunOneByOneDoubleDispatchForFirst;
   import controler.animation.control.RunOneByOneIndeed;
   import controler.animation.control.RunOneByOneStrick;
   import game.data.skill.SkillAndBuffXMLManager;
   import model.PlayerListModel;
   import model.PlayerModel;
   
   public class EletricParser
   {
      
      public function EletricParser()
      {
         super();
      }
      
      public static function getEletricActions(param1:AttackADT, param2:DefenseADTList) : AbActionRunner
      {
         var _loc4_:IAction = null;
         var _loc5_:PlayerModel = null;
         var _loc6_:Vector.<DefenseADT> = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:AbActionRunner = null;
         var _loc10_:AbActionRunner = null;
         var _loc11_:PlayerModel = null;
         var _loc12_:IAction = null;
         var _loc13_:BaseActionForPlayLinkPositionAnimation = null;
         var _loc14_:RunOneByOneDoubleDispatchForFirst = null;
         var _loc3_:RunOneByOneStrick = new RunOneByOneStrick();
         BaseAttackParse.generateAttackCommand(param1,_loc3_,null,param2);
         if(Boolean(param1) && param1.hasSkill)
         {
            _loc5_ = PlayerListModel.instance.indexPlayer(param1.actorID);
            _loc4_ = BuffParse.generateTypeAllBuffCommands(param1,param2,BattleConstNames.BUFF_BEFOR_ACTION);
            if((_loc4_ as AbActionRunner).actionNumer > 0)
            {
               _loc3_.pushOneCommand(_loc4_);
            }
            _loc6_ = param2.beAttackList;
            _loc7_ = int(_loc6_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               _loc11_ = PlayerListModel.instance.indexPlayer(_loc6_[_loc8_].uid);
               _loc12_ = BaseDefenseParse.getOneUnderAttackerActions(_loc6_[_loc8_],param1,false);
               _loc14_ = new RunOneByOneDoubleDispatchForFirst();
               if(_loc8_ == 0)
               {
                  _loc13_ = lineAnimation(param1.actorID,_loc6_[0].uid,param1.skillID);
                  _loc14_.pushOneCommand(_loc13_);
                  _loc14_.pushOneCommand(_loc12_);
                  _loc14_.watcher = _loc13_;
                  _loc3_.pushOneCommand(_loc14_);
               }
               else
               {
                  _loc13_ = lineAnimation(_loc6_[_loc8_ - 1].uid,_loc6_[_loc8_].uid,param1.skillID);
                  _loc14_.pushOneCommand(_loc13_);
                  _loc14_.pushOneCommand(_loc12_);
                  _loc14_.watcher = _loc13_;
                  _loc3_.pushOneCommand(_loc14_);
               }
               _loc13_.fix = 8;
               _loc8_++;
            }
            _loc9_ = BuffParse.generateTypeAllBuffCommands(param1,param2,BattleConstNames.BUFF_WHEN_ACTION) as AbActionRunner;
            if(_loc9_.actionNumer > 0)
            {
               _loc3_.pushOneCommand(_loc9_);
            }
            _loc10_ = BuffParse.generateTypeAllBuffCommands(param1,param2,BattleConstNames.BUFF_AFTER_ACTION) as AbActionRunner;
            if(_loc10_.actionNumer > 0)
            {
               _loc3_.pushOneCommand(_loc10_);
            }
         }
         return _loc3_;
      }
      
      public static function getEletricComplexActions(param1:AttackADT, param2:DefenseADTList) : AbActionRunner
      {
         var _loc6_:uint = 0;
         var _loc11_:AttackADT = null;
         var _loc12_:AbActionRunner = null;
         var _loc13_:RunOneByOne = null;
         var _loc14_:AbActionRunner = null;
         var _loc15_:BaseActionForRageChange = null;
         var _loc3_:RunOneByOneIndeed = new RunOneByOneIndeed();
         var _loc4_:Vector.<AttackADT> = new Vector.<AttackADT>();
         var _loc5_:Vector.<DefenseADTList> = new Vector.<DefenseADTList>();
         _loc4_.push(param1);
         _loc5_.push(param2);
         var _loc7_:int = int(param2.subDenfseCommand.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc11_ = new AttackADT();
            _loc11_.attackData = param2.subDenfseCommand[_loc8_].data;
            if(param1.skillID != _loc6_)
            {
               _loc4_.push(_loc11_);
               _loc5_.push(param2.subDenfseCommand[_loc8_]);
            }
            else
            {
               _loc4_.unshift(_loc11_);
               _loc5_.unshift(param2.subDenfseCommand[_loc8_]);
            }
            _loc8_++;
         }
         var _loc9_:AbActionRunner = getEletricActions(_loc4_[0],_loc5_[0]);
         _loc3_.pushOneCommand(_loc9_);
         _loc4_.shift();
         _loc5_.shift();
         var _loc10_:int = 0;
         while(_loc10_ < _loc4_.length)
         {
            _loc12_ = BuffParse.generateTypeAllBuffCommands(_loc4_[_loc10_],_loc5_[_loc10_],BattleConstNames.BUFF_BEFOR_ACTION) as AbActionRunner;
            if((Boolean(_loc12_)) && _loc12_.actionNumer > 0)
            {
               _loc3_.pushOneCommand(_loc12_);
            }
            _loc13_ = new RunOneByOne();
            BaseDefenseParse.generateDefenseCommand(_loc4_[_loc10_],_loc5_[_loc10_],_loc13_);
            _loc3_.pushOneCommand(_loc13_);
            _loc14_ = BuffParse.generateTypeAllBuffCommands(_loc4_[_loc10_],_loc5_[_loc10_],BattleConstNames.BUFF_AFTER_ACTION) as AbActionRunner;
            if(_loc14_ != null && _loc14_.actionNumer > 0)
            {
               _loc3_.pushOneCommand(_loc14_);
            }
            if(Boolean(_loc4_[_loc10_]) && _loc4_[_loc10_].rage != 0)
            {
               _loc15_ = new BaseActionForRageChange();
               !_loc15_ && (_loc15_);
               _loc15_.pushRageData(_loc4_[_loc10_].actorID,_loc4_[_loc10_].rage);
               _loc4_[_loc10_].resetRage();
            }
            if(_loc15_)
            {
               _loc3_.pushOneCommand(_loc15_);
            }
            _loc10_++;
         }
         return _loc3_;
      }
      
      public static function lineAnimation(param1:uint, param2:uint, param3:uint) : BaseActionForPlayLinkPositionAnimation
      {
         var _loc5_:BaseActionForPlayLinkPositionAnimation = null;
         var _loc4_:String = SkillAndBuffXMLManager.indexRemoteSkillActionName(param3);
         var _loc6_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         var _loc7_:PlayerModel = PlayerListModel.instance.indexPlayer(param2);
         _loc5_ = new BaseActionForPlayLinkPositionAnimation();
         _loc5_.animationName = _loc4_;
         if(Boolean(_loc6_ && _loc6_.playerUI) && Boolean(_loc7_) && Boolean(_loc7_.playerUI))
         {
            _loc5_.from = _loc6_;
            _loc5_.to = _loc7_;
         }
         return _loc5_;
      }
   }
}

