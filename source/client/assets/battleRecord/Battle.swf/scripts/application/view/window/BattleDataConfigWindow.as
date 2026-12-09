package application.view.window
{
   import application.model.BattleDataProxy;
   import application.view.components.ConfigBattlePannel;
   import application.view.components.PropertyADT;
   import application.view.components.Space;
   import battleConfig.BattleNotificationsNames;
   import display.PlayerRole;
   import display.grid.BattleGrid;
   import display.grid.Parallelogram;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.mvc.AppFacade;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextArea;
   import model.PlayerListModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   import util.TransFormToolOfBattleNineGrid;
   
   public final class BattleDataConfigWindow extends AbstractWindow
   {
      
      private var warCanvas:UISprite;
      
      private var animationCanvas:UISprite;
      
      private var magicCanvas:UISprite;
      
      private var userInfoCanvas:Sprite;
      
      private var _popWindow:ConfigBattlePannel;
      
      private var grid:BattleGrid;
      
      private var boardList:Vector.<Space>;
      
      private var mainContainer:Sprite;
      
      private var sendInfo:Button;
      
      private var changeBg:Button;
      
      private var teamAlist:Vector.<PlayerRole> = new Vector.<PlayerRole>();
      
      private var teamBlist:Vector.<PlayerRole> = new Vector.<PlayerRole>();
      
      private var playerData:Object = {};
      
      private var replayStringLabel:TextArea;
      
      private var imgIndex:uint = 0;
      
      private var backImg:Sprite;
      
      private var lastChoose:Space;
      
      private var lastPosition:Parallelogram;
      
      private var playerNum:uint = 10000000;
      
      public function BattleDataConfigWindow()
      {
         super();
      }
      
      public function ini() : void
      {
         this.addBackGroundWithIndex();
         this.boardList = new Vector.<Space>();
         this.mainContainer = new Sprite();
         this.addChild(this.mainContainer);
         this.warCanvas = new UISprite();
         this.magicCanvas = new UISprite();
         this.userInfoCanvas = new Sprite();
         this.animationCanvas = new UISprite();
         this.addChild(this.warCanvas);
         this.addChild(this.magicCanvas);
         this.addChild(this.userInfoCanvas);
         this.addChild(this.animationCanvas);
         this.magicCanvas.mouseChildren = false;
         this.magicCanvas.mouseEnabled = false;
         this.userInfoCanvas.mouseChildren = false;
         this.userInfoCanvas.mouseEnabled = false;
         this.animationCanvas.mouseChildren = false;
         this.animationCanvas.mouseEnabled = false;
         SourceManager.instance.warLayer = this.warCanvas;
         SourceManager.instance.magicLayer = this.magicCanvas;
         SourceManager.instance.userInfoLayer = this.userInfoCanvas;
         SourceManager.instance.animationCanvas = this.animationCanvas;
         AppFacade.instance.registerMediator(new BattleDataConfigWindowMediator(this));
         this._popWindow = new ConfigBattlePannel();
         this._popWindow.idStart = this.playerNum;
         this.sendInfo = new Button("发送数据");
         this.sendInfo.x = 200;
         this.sendInfo.y = 200;
         this.addChild(this.sendInfo);
         this.sendInfo.addEventListener(MouseEvent.CLICK,this.sendTeamInfo);
         this.changeBg = new Button("换背景",null,80);
         this.changeBg.x = 340;
         this.changeBg.y = 200;
         this.addChild(this.changeBg);
         this.changeBg.addEventListener(MouseEvent.CLICK,this.handleChangeBg);
         this.replayStringLabel = new TextArea("",200,100);
         this.addChild(this.replayStringLabel);
         this.replayStringLabel.x = 440;
         this.replayStringLabel.y = 240;
         var _loc1_:Button = new Button("播放录像");
         _loc1_.x = 600;
         _loc1_.y = 240;
         this.addChild(_loc1_);
         _loc1_.addEventListener(MouseEvent.CLICK,this.onReplayClick);
         if(SourceManager.mode == SourceManager.MODE_LOCALTEST)
         {
         }
         this.grid = SourceManager.instance.grid;
      }
      
      protected function onReplayClick(param1:MouseEvent) : void
      {
         var _loc2_:BattleDataProxy = null;
         if(Boolean(this.replayStringLabel) && Boolean(this.replayStringLabel.text != "") && this.replayStringLabel.text.length > 50)
         {
            _loc2_ = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
            _loc2_.socketData = this.replayStringLabel.text;
            _loc2_.battleData = _loc2_.regetBattleData();
            AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_BATTTEL,_loc2_.battleData);
         }
      }
      
      protected function addBackGroundWithIndex() : void
      {
         if(!this.backImg)
         {
            this.backImg = new Sprite();
            this.addChild(this.backImg);
         }
         this.imgIndex %= SourceManager.instance.imgManager.totalimgNumber;
         var _loc1_:Bitmap = new Bitmap(SourceManager.instance.imgManager.indexBitmapData(this.imgIndex));
         while(this.backImg.numChildren > 0)
         {
            this.backImg.removeChildAt(0);
         }
         this.backImg.addChild(_loc1_);
         ++this.imgIndex;
      }
      
      private function createBoards() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:Vector.<Parallelogram> = null;
         var _loc4_:uint = 0;
         var _loc5_:Space = null;
         var _loc1_:uint = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = _loc1_;
            if(_loc2_ > 2)
            {
               _loc2_ += 2;
            }
            _loc3_ = this.grid.getRowBoardsFromUpToDown(_loc2_);
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               _loc5_ = new Space();
               this.boardList.push(_loc5_);
               this.mainContainer.addChild(_loc5_);
               _loc5_.para = _loc3_[_loc4_];
               _loc5_.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
               _loc5_.addEventListener(MouseEvent.CLICK,this.onClick);
               _loc5_.buttonMode = true;
               _loc4_++;
            }
            _loc1_++;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.lastChoose = param1.target as Space;
         (param1.target as Space).removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         (param1.target as Space).removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         (param1.target as Space).mouseDown();
         if(this._popWindow)
         {
            this._popWindow.dispose();
         }
         this._popWindow = new ConfigBattlePannel();
         this._popWindow.idStart = this.playerNum;
         if(!this._popWindow.parent)
         {
            PopUpCenter.addPopUp("battleSkillConfigWindow",this._popWindow,true,true);
            this._popWindow.closeHander = this.onWindownClosed;
         }
         if((param1.target as Space).para.playerID > 0 && Boolean(this.playerData["player" + (param1.target as Space).para.playerID]))
         {
            this._popWindow.propertyList = this.playerData["player" + (param1.target as Space).para.playerID];
         }
         this._popWindow.start();
         this.lastPosition = this.lastChoose.para;
      }
      
      private function onWindownClosed() : void
      {
         var _loc1_:PlayerRole = null;
         PopUpCenter.removePopUp("battleSkillConfigWindow");
         if(!this._popWindow.cancle)
         {
            this.playerData["player" + this._popWindow.uid] = this._popWindow.propertyList;
            _loc1_ = this.index(this._popWindow.uid);
            if(this._popWindow.isDelete)
            {
               if(_loc1_)
               {
                  this.playerData["player" + _loc1_.uid] = null;
                  if(_loc1_.position.teamid == 1)
                  {
                     this.deletFromA(this._popWindow.uid);
                  }
                  else
                  {
                     this.deletFromB(this._popWindow.uid);
                  }
               }
            }
            else if(!_loc1_)
            {
               this.addPlayer(this._popWindow.uid,this.lastChoose.para);
            }
         }
         if(this.lastChoose)
         {
            this.lastChoose.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         }
      }
      
      private function addPlayer(param1:uint, param2:Parallelogram) : void
      {
         var _loc3_:PlayerRole = null;
         _loc3_ = new PlayerRole(param1,"stand",param2,this._popWindow.heroTypeIndex,10001);
         _loc3_.mouseChildren = false;
         _loc3_.mouseEnabled = false;
         param2.playerID = param1;
         this.mainContainer.addChild(_loc3_);
         if(param2.teamid == 1)
         {
            this.teamAlist.push(_loc3_);
         }
         else
         {
            TransFormToolOfBattleNineGrid.flop(_loc3_);
            this.teamBlist.push(_loc3_);
         }
         _loc3_.x = param2.centerPoint.x;
         _loc3_.y = param2.centerPoint.y;
         ++this.playerNum;
      }
      
      private function index(param1:uint) : PlayerRole
      {
         var _loc2_:uint = this.teamAlist.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.teamAlist[_loc3_].uid == param1)
            {
               return this.teamAlist[_loc3_];
            }
            _loc3_++;
         }
         var _loc4_:uint = this.teamBlist.length;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            if(this.teamBlist[_loc5_].uid == param1)
            {
               return this.teamBlist[_loc5_];
            }
            _loc5_++;
         }
         return null;
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         (param1.target as Space).mouseUP();
         (param1.target as Space).removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         (param1.target as Space).addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         (param1.target as Space).mouseOver();
         (param1.target as Space).addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      protected function handleChangeBg(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.addBackGroundWithIndex();
      }
      
      protected function sendTeamInfo(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         param1.stopImmediatePropagation();
         if(!BabelTimeSocket.getInstance().connected())
         {
            BabelTimeSocket.getInstance().addEventListener(Event.CONNECT,this.onConnectHandle);
            BabelTimeSocket.getInstance().connect("192.168.2.100",7777);
         }
         else if(SourceManager.instance.fakeBattleData)
         {
            AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_FAKE_DATA);
         }
         else
         {
            _loc2_ = {
               "team1":this.sendAInfo(),
               "team2":this.sendBInfo()
            };
            BabelTimeSocket.getInstance().sendMessage("battle.test",new SocketCallback(BattleNotificationsNames.HANDLE_BATTLE_DATA),this.sendAInfo(),this.sendBInfo());
         }
      }
      
      private function onConnectHandle(param1:*) : void
      {
         BabelTimeSocket.getInstance().removeEventListener(Event.CONNECT,this.onConnectHandle);
         var _loc2_:Object = {
            "team1":this.sendAInfo(),
            "team2":this.sendBInfo()
         };
         BabelTimeSocket.getInstance().sendMessage("battle.test",new SocketCallback(BattleNotificationsNames.HANDLE_BATTLE_DATA),this.sendAInfo(),this.sendBInfo());
      }
      
      private function callBack(param1:SocketDataEvent = null) : void
      {
         this.deletAll();
      }
      
      private function deletAll() : void
      {
         var _loc1_:uint = this.teamAlist.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            this.deletFromA(this.teamAlist[0].uid);
            _loc2_++;
         }
         var _loc3_:uint = this.teamBlist.length;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            this.deletFromB(this.teamBlist[0].uid);
            _loc4_++;
         }
      }
      
      private function deletFromA(param1:uint) : void
      {
         var _loc2_:uint = this.teamAlist.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.teamAlist[_loc3_].uid == param1)
            {
               this.teamAlist[_loc3_].position.playerID = 0;
               this.teamAlist[_loc3_].parent.removeChild(this.teamAlist[_loc3_]);
               this.teamAlist.splice(_loc3_,1);
               return;
            }
            _loc3_++;
         }
      }
      
      private function deletFromB(param1:uint) : void
      {
         var _loc2_:uint = this.teamBlist.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.teamBlist[_loc3_].uid == param1)
            {
               this.teamBlist[_loc3_].position.playerID = 0;
               this.teamBlist[_loc3_].parent.removeChild(this.teamBlist[_loc3_]);
               this.teamBlist.splice(_loc3_,1);
               return;
            }
            _loc3_++;
         }
      }
      
      private function sendAInfo() : Array
      {
         var _loc1_:uint = this.teamAlist.length;
         var _loc2_:Array = [];
         var _loc3_:uint = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_[_loc3_] = {"position":this.grid.getTeamAPosion(this.teamAlist[_loc3_].position).toString()};
            this.tracePlayerData(this.teamAlist[_loc3_].uid,_loc2_[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function tracePlayerData(param1:uint, param2:Object = null) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:Array = null;
         var _loc7_:PropertyADT = null;
         var _loc3_:Vector.<PropertyADT> = this.playerData["player" + param1];
         if(_loc3_)
         {
            _loc4_ = _loc3_.length;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               if(Boolean(param2) && _loc3_[_loc5_].showType == PropertyADT.SHOW_BY_INPUT)
               {
                  _loc6_ = _loc3_[_loc5_].defaultValue as Array;
                  if(_loc3_[_loc5_].propertyName == "hid")
                  {
                     _loc7_ = new PropertyADT({
                        "nickName":"人物id",
                        "name":"uid",
                        "defaultValue":[String(_loc3_[_loc5_].defaultValue)],
                        "showType":"input"
                     });
                     _loc3_.push(_loc7_);
                  }
                  if(_loc3_[_loc5_].propertyName == "arrSkill" || _loc3_[_loc5_].propertyName == "arrImmunedEffect")
                  {
                     if(!_loc6_)
                     {
                        if(_loc3_[_loc5_].defaultValue == null || _loc3_[_loc5_].defaultValue == "")
                        {
                           _loc6_ = [];
                        }
                        else
                        {
                           _loc6_ = [_loc3_[_loc5_].defaultValue];
                        }
                     }
                     param2[_loc3_[_loc5_].propertyName] = _loc6_;
                  }
                  else if(Boolean(_loc6_) && Boolean(_loc6_.length == 1) && _loc3_[_loc5_].propertyName != "arrSkill")
                  {
                     param2[_loc3_[_loc5_].propertyName] = _loc3_[_loc5_].defaultValue[0];
                  }
                  else if(!(Boolean(_loc6_) && _loc6_.length == 0))
                  {
                     if(_loc3_[_loc5_].defaultValue != null && _loc3_[_loc5_].defaultValue != "")
                     {
                        param2[_loc3_[_loc5_].propertyName] = _loc3_[_loc5_].defaultValue;
                     }
                  }
               }
               _loc5_++;
            }
         }
      }
      
      private function sendBInfo() : Array
      {
         var _loc1_:uint = this.teamBlist.length;
         var _loc2_:Array = [];
         var _loc3_:uint = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_[_loc3_] = {"position":this.grid.getTeamBPosion(this.teamBlist[_loc3_].position).toString()};
            this.tracePlayerData(this.teamBlist[_loc3_].uid,_loc2_[_loc3_]);
            _loc3_++;
         }
         return _loc2_;
      }
      
      override public function getClass() : Object
      {
         return null;
      }
      
      override public function show() : void
      {
         this.ini();
         this.createBoards();
      }
      
      override public function close() : void
      {
      }
      
      override public function dispose() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         super.close();
         AppFacade.instance.removeMediator(BattleDataConfigWindowMediator.NAME);
         if(this.warCanvas)
         {
            DisplayHelper.removeFromStage(this.warCanvas);
         }
         if(this.magicCanvas)
         {
            DisplayHelper.removeFromStage(this.magicCanvas);
         }
         if(this.userInfoCanvas)
         {
            DisplayHelper.removeFromStage(this.userInfoCanvas);
         }
         if(this.animationCanvas)
         {
            DisplayHelper.removeFromStage(this.animationCanvas);
         }
         if(this._popWindow)
         {
            this._popWindow.parent && this._popWindow.parent.removeChild(this._popWindow);
            this._popWindow.dispose();
            this._popWindow = null;
         }
         if(this.grid)
         {
            this.grid = null;
         }
         if(this.teamAlist)
         {
            _loc1_ = this.teamAlist.length;
            _loc2_ = 0;
            if(this.teamAlist)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc1_)
               {
                  this.teamAlist[_loc2_].dispose();
                  _loc2_++;
               }
               this.teamAlist = null;
            }
            if(this.teamBlist)
            {
               _loc1_ = this.teamBlist.length;
               _loc2_ = 0;
               while(_loc2_ < _loc1_)
               {
                  this.teamBlist[_loc2_].dispose();
                  _loc2_++;
               }
               this.teamBlist = null;
            }
            SourceManager.instance.releaseSource();
            if(this.sendInfo)
            {
               this.sendInfo.parent && this.sendInfo.parent.removeChild(this.sendInfo);
               this.sendInfo.removeEventListener(MouseEvent.CLICK,this.sendTeamInfo);
               this.sendInfo.dispose();
               this.sendInfo = null;
            }
         }
         this.playerData = {};
         PlayerListModel.instance.release();
      }
   }
}

