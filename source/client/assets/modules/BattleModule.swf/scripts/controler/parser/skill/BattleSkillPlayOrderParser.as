package controler.parser.skill
{
   import application.view.components.AlertInfo;
   import controler.BattleConstNames;
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.ADT.DefenseADTList;
   import controler.animation.baseAction.BaseActionForPlayAnimation;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.AbActionRunner;
   import controler.animation.control.RunInOneTime;
   import controler.animation.control.RunOneByOne;
   import controler.animation.control.RunOneByOneStrick;
   import controler.parser.BaseDefenseParse;
   import controler.parser.UnderAttackParse;
   import display.grid.Parallelogram;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import mmo.ui.control.PopUpCenter;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class BattleSkillPlayOrderParser
   {
      
      private var _skillId:uint;
      
      private var _defensADTList:DefenseADTList;
      
      private var _attadt:AttackADT;
      
      private var _result:AbActionRunner;
      
      private var _isTeamA:Boolean;
      
      public function BattleSkillPlayOrderParser()
      {
         super();
      }
      
      private function get isOnSameTeam() : Boolean
      {
         var _loc5_:uint = 0;
         var _loc9_:PlayerModel = null;
         if(!this._defensADTList.beAttackList)
         {
            return true;
         }
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._attadt.actorID);
         if(!_loc1_)
         {
            return true;
         }
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this._defensADTList.skillStartTargetID);
         var _loc3_:Parallelogram = _loc2_.postion;
         var _loc4_:uint = _loc1_.teamid;
         var _loc6_:int = 0;
         var _loc7_:uint = this._defensADTList.list.length;
         var _loc8_:uint = 0;
         while(_loc8_ < _loc7_)
         {
            if(this._defensADTList.list[_loc8_].uid > 0)
            {
               _loc9_ = PlayerListModel.instance.indexPlayer(this._defensADTList.list[_loc8_].uid);
               if(_loc9_)
               {
                  if(_loc5_ != _loc9_.postion.teamid)
                  {
                     _loc5_ = uint(_loc9_.postion.teamid);
                     if(_loc8_ != 0)
                     {
                        _loc6_++;
                     }
                  }
               }
            }
            _loc8_++;
         }
         if(_loc6_ == 0)
         {
            return _loc5_ == _loc4_;
         }
         return false;
      }
      
      private function get defenserIsTeamA() : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc9_:PlayerModel = null;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._attadt.actorID);
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this._defensADTList.skillStartTargetID);
         var _loc3_:Parallelogram = _loc2_.postion;
         var _loc4_:Boolean = _loc3_.teamid == 1;
         var _loc6_:int = 0;
         if(!this._defensADTList.beAttackList)
         {
            return _loc4_;
         }
         var _loc7_:uint = this._defensADTList.list.length;
         var _loc8_:uint = 0;
         while(_loc8_ < _loc7_)
         {
            if(this._defensADTList.list[_loc8_].uid > 0)
            {
               _loc9_ = PlayerListModel.instance.indexPlayer(this._defensADTList.list[_loc8_].uid);
               if(_loc9_)
               {
                  if(_loc5_ != (_loc9_.postion.teamid == 1))
                  {
                     _loc5_ = _loc9_.postion.teamid == 1;
                     if(_loc8_ != 0)
                     {
                        _loc6_++;
                     }
                  }
               }
            }
            _loc8_++;
         }
         if(_loc6_ == 0)
         {
            return _loc5_;
         }
         return _loc4_;
      }
      
      private function getRootNode(param1:BattleSkillGridOrderNode) : BattleSkillGridOrderNode
      {
         var _loc2_:Boolean = true;
         while(_loc2_)
         {
            if(param1.nodeType == BattleConstNames.NODE_ANIMATION || param1.nodeType == BattleConstNames.NODE_ONE_BY_ONE || param1.nodeType == BattleConstNames.NODE_IN_ONE_TIME || param1.nodeType == BattleConstNames.NODE_ONE_BY_ONE_STRICK)
            {
               _loc2_ = false;
               return param1;
            }
            param1 = param1.children[0];
         }
         return null;
      }
      
      private function getNextNode(param1:BattleSkillGridOrderNode, param2:AbActionRunner = null) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Parallelogram = null;
         var _loc5_:IAction = null;
         var _loc6_:IAction = null;
         var _loc7_:RunOneByOne = null;
         var _loc8_:RunInOneTime = null;
         var _loc9_:RunOneByOneStrick = null;
         var _loc10_:uint = 0;
         var _loc11_:Vector.<BattleSkillGridOrderNode> = null;
         var _loc12_:uint = 0;
         if(param1)
         {
            if(param1.nodeType == BattleConstNames.NODE_ANIMATION)
            {
               if(param1.value < 9999)
               {
                  _loc3_ = Boolean(SkillAndBuffXMLManager.indexSkillWillSkipSpace(this._skillId));
                  if(!_loc3_)
                  {
                     if(this._isTeamA)
                     {
                        _loc4_ = PlayerListModel.instance.grid.indexTeamAInfo(param1.value);
                     }
                     else
                     {
                        _loc4_ = PlayerListModel.instance.grid.indexTeamBInfo(param1.value);
                     }
                     if(Boolean(_loc4_) && _loc4_.playerID > 0)
                     {
                        _loc5_ = this.getAnimation(param1);
                        if(_loc5_)
                        {
                           param2.pushOneCommand(_loc5_);
                        }
                     }
                  }
                  else
                  {
                     _loc6_ = this.getAnimation(param1);
                     if(_loc6_ != null)
                     {
                        param2.pushOneCommand(_loc6_);
                     }
                  }
               }
            }
            else if(param1.nodeType == BattleConstNames.NODE_ONE_BY_ONE)
            {
               _loc7_ = new RunOneByOne();
               param2.pushOneCommand(_loc7_);
               param2 = _loc7_;
            }
            else if(param1.nodeType == BattleConstNames.NODE_IN_ONE_TIME)
            {
               _loc8_ = new RunInOneTime();
               param2.pushOneCommand(_loc8_);
               param2 = _loc8_;
            }
            else
            {
               if(param1.nodeType != BattleConstNames.NODE_ONE_BY_ONE_STRICK)
               {
                  PopUpCenter.addPopUp("alertInfo",new AlertInfo("解析错误:"),true,true);
                  throw new Error("解析错误");
               }
               _loc9_ = new RunOneByOneStrick();
               param2.pushOneCommand(_loc9_);
               param2 = _loc9_;
            }
         }
         if(param1.hasChild)
         {
            _loc10_ = param1.children.length;
            _loc11_ = param1.children;
            _loc12_ = 0;
            while(_loc12_ < _loc10_)
            {
               this.getNextNode(_loc11_[_loc12_],param2);
               _loc12_++;
            }
         }
      }
      
      private function getAnimation(param1:BattleSkillGridOrderNode, param2:Boolean = false) : IAction
      {
         var _loc6_:Parallelogram = null;
         var _loc7_:IAction = null;
         var _loc9_:PlayerModel = null;
         var _loc10_:String = null;
         var _loc3_:uint = uint(SkillAndBuffXMLManager.indexSkillMagicAttackNumberType(this._skillId));
         var _loc4_:Boolean = Boolean(SkillAndBuffXMLManager.indexSkillWillSkipSpace(this._skillId));
         var _loc5_:uint = uint(SkillAndBuffXMLManager.indexSkillMagicAttackType(this._skillId));
         if(!this._isTeamA)
         {
            _loc6_ = PlayerListModel.instance.grid.indexTeamBInfo(param1.value);
         }
         else
         {
            _loc6_ = PlayerListModel.instance.grid.indexTeamAInfo(param1.value);
         }
         var _loc8_:DefenseADT = this.indexDefnesADT(_loc6_.playerID);
         if(_loc5_ == 1)
         {
            if(_loc4_ == 0)
            {
               if(Boolean(_loc6_) && Boolean(_loc6_.playerID > 0) && Boolean(_loc8_))
               {
                  _loc7_ = BaseDefenseParse.getOneUnderAttackerActions(_loc8_,this._attadt);
               }
            }
            else if(Boolean(_loc6_) && Boolean(_loc6_.playerID > 0) && Boolean(_loc8_))
            {
               _loc7_ = BaseDefenseParse.getOneUnderAttackerActions(_loc8_,this._attadt);
            }
            else
            {
               _loc9_ = PlayerListModel.instance.indexPlayer(this._attadt.actorID);
               _loc10_ = SkillAndBuffXMLManager.indexSkillAttackName(this._attadt.skillID);
               if(_loc10_ != null && _loc10_ != "")
               {
                  _loc7_ = BaseDefenseParse.getOneSpaceMagicActions(_loc6_,this._attadt.skillID,_loc9_);
               }
            }
         }
         else if(Boolean(_loc6_) && Boolean(_loc6_.playerID > 0) && Boolean(_loc8_))
         {
            _loc7_ = BaseDefenseParse.getOneUnderAttackerActions(_loc8_,this._attadt,false);
         }
         return _loc7_;
      }
      
      private function indexDefnesADT(param1:uint) : DefenseADT
      {
         var _loc2_:uint = this._defensADTList.list.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._defensADTList.list[_loc3_].uid == param1)
            {
               return this._defensADTList.list[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function fakeAnimation(param1:AttackADT, param2:DefenseADTList, param3:String = null) : void
      {
         var _loc8_:Point = null;
         var _loc10_:AbActionRunner = null;
         var _loc12_:Point = null;
         var _loc13_:uint = 0;
         var _loc14_:Vector.<BattleSkillGridOrderNode> = null;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         var _loc17_:BaseActionForPlayAnimation = null;
         var _loc18_:String = null;
         var _loc19_:BaseActionForPlayAnimation = null;
         var _loc20_:RunOneByOne = null;
         var _loc21_:RunOneByOne = null;
         this._defensADTList = param2;
         this._attadt = param1;
         this._skillId = this._attadt.skillID;
         var _loc4_:Boolean = Boolean(SkillAndBuffXMLManager.indexSkillIsFullScreenSkill(this._skillId));
         if((_loc4_) || param3 == "Oc0D0sA")
         {
            this._result = UnderAttackParse.generateUnderAttackInSameTime(this._defensADTList.list,this._attadt) as AbActionRunner;
            return;
         }
         var _loc5_:BattleSkillPlayNodesParser = new BattleSkillPlayNodesParser();
         var _loc6_:PlayerModel = PlayerListModel.instance.indexPlayer(this._defensADTList.skillStartTargetID);
         this._isTeamA = this.defenserIsTeamA;
         var _loc7_:Boolean = Boolean(SkillAndBuffXMLManager.indexSkillIsFixSkill(this._skillId));
         if(!_loc7_)
         {
            if(this.isOnSameTeam)
            {
               this._result = UnderAttackParse.generateUnderAttackInSameTime(this._defensADTList.list,this._attadt) as AbActionRunner;
               return;
            }
            if(_loc6_)
            {
               _loc5_.centerPoint = _loc6_.postion;
               _loc8_ = _loc6_.postion.centerPoint;
            }
            else
            {
               _loc5_.centerPoint = PlayerListModel.instance.grid.teamBCenterPoint;
               _loc8_ = PlayerListModel.instance.grid.teamBCenterPoint.centerPoint;
            }
         }
         else
         {
            _loc12_ = new Point();
            if(_loc6_)
            {
               _loc12_ = _loc6_.playerUI.heartPoint;
            }
            if(!this._isTeamA)
            {
               _loc5_.centerPoint = SourceManager.instance.grid.teamBCenterPoint;
               _loc8_ = SourceManager.instance.grid.teamBCenterPoint.centerPoint.clone().add(_loc12_.clone());
            }
            else
            {
               _loc5_.centerPoint = SourceManager.instance.grid.teamACenterPoint;
               _loc8_ = SourceManager.instance.grid.teamACenterPoint.centerPoint.clone().add(_loc12_.clone());
            }
         }
         if(!param3)
         {
            _loc5_.startParse();
         }
         else
         {
            _loc5_.startParse(param3,this._isTeamA);
         }
         var _loc9_:BattleSkillGridOrderNode = this.getRootNode(_loc5_.gridRootNode);
         if(_loc9_.nodeType == BattleConstNames.NODE_ONE_BY_ONE)
         {
            _loc10_ = new RunOneByOne();
         }
         else if(_loc9_.nodeType == BattleConstNames.NODE_IN_ONE_TIME)
         {
            _loc10_ = new RunInOneTime();
         }
         else if(_loc9_.nodeType == BattleConstNames.NODE_ONE_BY_ONE_STRICK)
         {
            _loc10_ = new RunOneByOneStrick();
         }
         if(_loc9_.hasChild)
         {
            _loc13_ = _loc9_.children.length;
            _loc14_ = _loc9_.children;
            _loc15_ = 0;
            _loc15_ = 0;
            while(_loc15_ < _loc13_)
            {
               this.getNextNode(_loc14_[_loc15_],_loc10_);
               _loc15_++;
            }
         }
         var _loc11_:uint = uint(SkillAndBuffXMLManager.indexSkillMagicAttackType(this._skillId));
         if(_loc11_ == 2)
         {
            if(Boolean(this._defensADTList.beAttackList) && this._defensADTList.beAttackList.length > 0)
            {
               _loc16_ = SkillAndBuffXMLManager.indexSkillAttackName(this._skillId);
               _loc17_ = new BaseActionForPlayAnimation(_loc16_,SourceManager.instance.magicLayer,_loc8_,this._isTeamA);
               _loc18_ = SkillAndBuffXMLManager.indexSkillUnderHitName(this._skillId);
               if((Boolean(_loc18_)) && _loc18_ != "")
               {
                  _loc19_ = new BaseActionForPlayAnimation(_loc18_,SourceManager.instance.underAnimationLayer,_loc8_);
               }
               if(_loc17_ != null || _loc19_ != null)
               {
                  if(_loc17_ != null)
                  {
                     _loc20_ = new RunOneByOne();
                     _loc20_.pushOneCommand(_loc17_);
                  }
                  if(_loc19_)
                  {
                     _loc21_ = new RunOneByOne();
                     _loc21_.pushOneCommand(_loc19_);
                  }
                  this._result = new RunOneByOne();
                  if(_loc20_)
                  {
                     this._result.pushOneCommand(_loc20_);
                  }
                  if(_loc21_)
                  {
                     this._result.pushOneCommand(_loc21_);
                  }
                  this._result.pushOneCommand(_loc10_);
               }
               else
               {
                  this._result = _loc10_;
               }
            }
            else
            {
               this._result = new RunOneByOne();
            }
         }
         else
         {
            this._result = _loc10_;
         }
      }
      
      public function get result() : AbActionRunner
      {
         return this._result;
      }
   }
}

