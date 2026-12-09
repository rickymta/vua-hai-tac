package game.modules.world.view.com
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class PortPanel extends UISprite
   {
      
      private var btnPortCamp:ImgButton;
      
      private var btnPort:ImgButton;
      
      private var bg:UISkin;
      
      public var isCheck:Boolean;
      
      private var normalPortid:int;
      
      private var campPortid:int;
      
      public function PortPanel()
      {
         super();
         this.bg = UIManager.getUISkin("green_bottombg");
         this.bg.x = -20;
         this.bg.y = 27;
         addChild(this.bg);
         this.btnPortCamp = new ImgButton(UIManager.getMultiUISkin("btn_goGroupPort"));
         this.btnPort = new ImgButton(UIManager.getMultiUISkin("btn_goNormalPort"));
         this.btnPortCamp.addEventListener(MouseEvent.CLICK,this.clickCamp);
         this.btnPort.addEventListener(MouseEvent.CLICK,this.clickNormal);
      }
      
      private function clickNormal(param1:Event) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_PortCampWindow,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         _loc2_.data = {"id":this.normalPortid};
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function clickCamp(param1:Event) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:Object = WordMapUtil.isChildPort(this.campPortid);
         _loc2_ = new ModuleParams(ModuleName.module_GroupPortCampWindow,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.isModel = false;
         _loc2_.data = {"id":_loc3_};
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      public function checkShow(param1:int) : void
      {
         var _loc7_:XML = null;
         var _loc8_:Array = null;
         if(this.isCheck)
         {
            return;
         }
         this.campPortid = -1;
         this.normalPortid = -1;
         this.isCheck = true;
         var _loc2_:int = int(WordMapUtil.getTownForPort(MainData.getInstance().userData.curSeaPort).@townId);
         var _loc3_:int = int(WordMapUtil.getTownForPort(param1).@townId);
         if(_loc2_ != _loc3_)
         {
            this.visible = false;
            return;
         }
         var _loc4_:XML = WordMapUtil.getSeaPortItem(MainData.getInstance().userData.curSeaPort);
         var _loc5_:XML = WordMapUtil.getSeaPortItem(param1);
         var _loc6_:Array = [];
         for each(_loc7_ in XmlManager.seaPortConf)
         {
            if(_loc7_.@townId == _loc3_)
            {
               _loc6_.push(_loc7_);
            }
         }
         if(_loc5_.@type == 101)
         {
            for each(_loc7_ in _loc6_)
            {
               if(_loc7_.@type == 1 || _loc7_.@type == 2 || _loc7_.@type == 3)
               {
                  this.campPortid = _loc7_.@portId;
                  break;
               }
            }
         }
         else
         {
            this.campPortid = param1;
            for each(_loc7_ in _loc6_)
            {
               if(_loc7_.@type == 101)
               {
                  this.normalPortid = _loc7_.@portId;
                  break;
               }
            }
         }
         _loc8_ = [];
         if(this.normalPortid != -1)
         {
            addChild(this.btnPort);
            _loc8_.push(this.btnPort);
         }
         else
         {
            this.btnPort.parent && this.btnPort.parent.removeChild(this.btnPort);
         }
         if(this.campPortid != -1)
         {
            addChild(this.btnPortCamp);
            if(_loc8_.length)
            {
               this.btnPortCamp.x = 65;
            }
            else
            {
               this.btnPortCamp.x = 0;
            }
            _loc8_.push(this.btnPortCamp);
         }
         else
         {
            this.btnPortCamp.parent && this.btnPortCamp.parent.removeChild(this.btnPortCamp);
         }
         if(_loc8_.length)
         {
            this.visible = true;
            this.bg.width = _loc8_.length * 65 + 40;
         }
         else
         {
            this.visible = false;
         }
      }
   }
}

