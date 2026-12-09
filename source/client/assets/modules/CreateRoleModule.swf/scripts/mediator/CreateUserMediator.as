package mediator
{
   import command.CreateRoleCommand;
   import command.NamedForRoleCommand;
   import flash.events.DataEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.Environment;
   import game.data.PirateMediator;
   import game.data.user.RolesManager;
   import game.events.BaseEvent;
   import game.manager.UrlManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import org.puremvc.as3.interfaces.INotification;
   import proxy.CreateUserProxy;
   import util.Globalization;
   import view.CreateUserPanel;
   
   public class CreateUserMediator extends PirateMediator
   {
      
      public static const NAME:String = "mediator.CreateUserMediator";
      
      private var women_randomNames:Array;
      
      private var man_randomNames:Array;
      
      private var selectID:int;
      
      private var loadNum:int;
      
      public function CreateUserMediator(param1:Object = null)
      {
         super(NAME,param1);
         CreateUserPanel(param1).showHandler = this.showHandler;
         CreateUserPanel(param1).addEventListener(CreateUserPanel.ENTER_GAME,this.enterGameHandler);
         CreateUserPanel(param1).addEventListener(CreateUserPanel.GET_RANDOMNAME,this.getRandomNameHandler);
         CreateUserPanel(param1).addEventListener(CreateUserPanel.CHANGE_ROLE,this.changeRoleHandler);
         CreateUserPanel(param1).addEventListener(KeyboardEvent.KEY_DOWN,this.clickKeyHandler);
         CreateUserPanel(param1).addEventListener(KeyboardEvent.KEY_UP,this.clickKeyHandler);
         CreateUserPanel(param1).mc.btn_enterGame.enabled = false;
      }
      
      private function clickKeyHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function showHandler(param1:Object) : void
      {
         this.loadImgHandler();
      }
      
      private function changeRoleHandler(param1:DataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:int = int(param1.data);
         if(this.selectID)
         {
            _loc3_ = RolesManager.instance.getRoleSexByID(this.selectID);
            _loc4_ = RolesManager.instance.getRoleSexByID(_loc2_);
            if(_loc3_ != _loc4_)
            {
               this.getRandomNameHandler(param1);
            }
         }
         else
         {
            this.getRandomNameHandler(param1);
         }
         this.selectID = _loc2_;
      }
      
      private function getRandomNameHandler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         this.selectID = int(param1.data);
         var _loc2_:Boolean = Boolean(RolesManager.instance.getSexIsMan(this.selectID));
         if(_loc2_)
         {
            _loc3_ = this.man_randomNames;
         }
         else
         {
            _loc3_ = this.women_randomNames;
         }
         if(Boolean(_loc3_) && _loc3_.length > 0)
         {
            Label(viewComponent.mc.txt_input).text = _loc3_.pop().name;
         }
         else
         {
            _loc4_ = int(RolesManager.instance.getSexIsMan(this.selectID));
            facade.sendNotification(NoticeConst.CS_RANDOM_NAME,_loc4_);
         }
      }
      
      private function enterRolesPanel() : void
      {
         var _loc4_:String = null;
         this.loadNum = 1;
         var _loc1_:Vector.<int> = RolesManager.instance.getRolesID();
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc4_ = RolesManager.instance.getHalfBodyByID(_loc1_[_loc3_]);
            _loc2_.push(UrlManager.getRoleImgUrl(_loc4_));
            _loc3_++;
         }
         Core.dataLib.load(_loc2_,this.loadImgHandler,this.loadingHandler);
      }
      
      private function loadingHandler() : void
      {
         var _loc1_:Vector.<int> = RolesManager.instance.getRolesID();
         sendNotification(NoticeConst.LOADING_CONTEXT,["",this.loadNum / _loc1_.length]);
         ++this.loadNum;
      }
      
      private function loadImgHandler() : void
      {
         CreateUserPanel(viewComponent).mc.visible = true;
         CreateUserPanel(viewComponent).mc.btn_enterGame.enabled = true;
         var _loc1_:int = int(Math.random() * 6) + 1;
         switch(_loc1_)
         {
            case 1:
               CreateUserPanel(viewComponent).mc.btn_soldier.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            case 2:
               CreateUserPanel(viewComponent).mc.btn_summoner.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            case 3:
               CreateUserPanel(viewComponent).mc.btn_musician.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            case 4:
               CreateUserPanel(viewComponent).mc.btn_sailor.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            case 5:
               CreateUserPanel(viewComponent).mc.btn_sniper.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            case 6:
               CreateUserPanel(viewComponent).mc.btn_swordsman.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      private function enterGameHandler(param1:BaseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.data.rid);
         var _loc3_:String = param1.data.rname;
         if(_loc3_ == "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("createRole.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":new Point(450,853)
            });
            return;
         }
         if(Environment.loadingParams.hasOwnProperty("maxChars"))
         {
            _loc4_ = int(Environment.loadingParams.maxChars);
         }
         else
         {
            _loc4_ = 6;
         }
         if(Environment.loadingParams.hasOwnProperty("minChars"))
         {
            if(_loc3_.length < Environment.loadingParams.minChars || _loc3_.length > _loc4_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("createRole.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px,
                  "point":new Point(450,853)
               });
               return;
            }
         }
         else if(_loc3_.length > _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("createRole.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":new Point(450,853)
            });
            return;
         }
         var _loc5_:int = int(RolesManager.instance.getRolesImgIDByID(_loc2_));
         facade.sendNotification(NoticeConst.CS_CREATEROLE,{
            "roleType":_loc2_,
            "roleName":_loc3_,
            "roleImg":_loc5_
         });
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_RANDOM_NAME,NamedForRoleCommand);
         facade.registerProxy(new CreateUserProxy());
         facade.registerCommand(NoticeConst.CS_CREATEROLE,CreateRoleCommand);
      }
      
      override public function onRemove() : void
      {
         this.man_randomNames = null;
         this.women_randomNames = null;
         facade.removeProxy(CreateUserProxy.NAME);
         facade.removeCommand(NoticeConst.CS_RANDOM_NAME);
         facade.removeCommand(NoticeConst.CS_CREATEROLE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_RANDOM_NAME:
               _loc2_ = param1.getBody() as Array;
               if(_loc2_[0])
               {
                  this.man_randomNames = _loc2_[1];
                  _loc3_ = this.man_randomNames;
               }
               else
               {
                  this.women_randomNames = _loc2_[1];
                  _loc3_ = this.women_randomNames;
               }
               if(Boolean(_loc3_) && Boolean(_loc3_.length))
               {
                  Label(viewComponent.mc.txt_input).text = _loc3_.pop().name;
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("createRole.3"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px,
                     "point":new Point(450,853)
                  });
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               viewComponent.resize();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_RANDOM_NAME,NoticeConst.STAGE_RESIZE];
      }
   }
}

