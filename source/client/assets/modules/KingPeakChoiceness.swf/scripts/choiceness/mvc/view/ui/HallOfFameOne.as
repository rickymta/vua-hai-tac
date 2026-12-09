package choiceness.mvc.view.ui
{
   import choiceness.mvc.proxy.UserFightInfo;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HallOfFameOne extends UISprite
   {
      
      private var unameLb:Label;
      
      private var userLvLb:Label;
      
      private var userFightForceLb:Label;
      
      private var userDegreeNum:Label;
      
      public var userStandModel:HeroStandAnimationWithToolTip;
      
      private var modelStandBg:UISkin;
      
      public var curUserObj:Object;
      
      public function HallOfFameOne()
      {
         super();
         this.unameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.unameLb.x = 150;
         this.unameLb.y = 35;
         addChild(this.unameLb);
         var _loc1_:UISkin = UIManager.getUISkin("tf_final");
         addChild(_loc1_);
         _loc1_.x = 165;
         _loc1_.y = 15;
         var _loc2_:Label = new Label(Globalization.getString("seeObj.14"),TextFormatLib.format_0xFFF000_12px_s);
         _loc2_.x = this.unameLb.x;
         _loc2_.y = this.unameLb.y + 20;
         addChild(_loc2_);
         this.userLvLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.userLvLb.x = _loc2_.x + _loc2_.textWidth;
         this.userLvLb.y = _loc2_.y;
         addChild(this.userLvLb);
         this.userFightForceLb = new Label("",TextFormatLib.format_0xff0000_12px);
         this.userFightForceLb.x = this.unameLb.x;
         this.userFightForceLb.y = this.userLvLb.y + 20;
         addChild(this.userFightForceLb);
         _loc2_ = new Label(Globalization.getString("peakFightRank.6"),TextFormatLib.format_0xFF00FF_12px);
         addChild(_loc2_);
         _loc2_.x = this.unameLb.x;
         _loc2_.y = this.userFightForceLb.y + 20;
         this.userDegreeNum = new Label("",TextFormatLib.format_0xDE23AA_12px);
         this.userDegreeNum.x = _loc2_.x + _loc2_.textWidth;
         this.userDegreeNum.y = _loc2_.y;
         addChild(this.userDegreeNum);
         this.modelStandBg = UIManager.getUISkin("standModelBg");
         this.modelStandBg.x = 0;
         this.modelStandBg.y = 135;
         addChild(this.modelStandBg);
         this.userStandModel = new HeroStandAnimationWithToolTip();
         this.userStandModel.y = -40;
         this.userStandModel.x = 25;
         addChild(this.userStandModel);
         this.userStandModel.mouseEnabled = this.userStandModel.mouseChildren = false;
      }
      
      public function setData(param1:UserFightInfo) : void
      {
         var str:String = null;
         var arrStr:Array = null;
         var skin:UISkin = null;
         var server_id:int = 0;
         var dressId:String = null;
         var modelNameStr:String = null;
         var modleArr:Array = null;
         var modelName:String = null;
         var userObj:UserFightInfo = param1;
         this.curUserObj = userObj;
         if(userObj.uid)
         {
            this.userFightForceLb.text = StringUtil.substitute(Globalization.getString("peakFightRank.7"),userObj.fightForce[userObj.final_rank]);
            this.unameLb.text = userObj.uname + "." + userObj.serverName;
            str = "";
            arrStr = ["tf_north","tf_west","tf_east","tf_sonth"];
            skin = UIManager.getUISkin(arrStr[userObj.divisionId - 1]);
            addChild(skin);
            skin.x = 150;
            skin.y = 15;
            server_id = int(Config.serverID.replace("game",""));
            if(MainData.getInstance().userData.uid == userObj.uid && server_id == userObj.server_id)
            {
               this.unameLb.textColor = 65280;
            }
            else
            {
               this.unameLb.textColor = 16759090;
            }
            this.userDegreeNum.text = String(userObj.totalPopular);
            this.userLvLb.text = userObj.level.toString();
            dressId = userObj.dressid;
            modelNameStr = "";
            if(int(dressId) != 2100011)
            {
               modelNameStr = XmlManager.itemsConf.children().item.(@id == dressId).attribute("canDressHero");
            }
            modelNameStr = XmlManager.itemsConf.children().item.(@id == dressId).attribute("canDressHero");
            if(modelNameStr == "")
            {
               this.userStandModel.refresh(userObj.htid);
            }
            else
            {
               modleArr = modelNameStr.split("|");
               modelName = "";
               modelName = modleArr[1];
               this.userStandModel.refreshWithSWFName(modelName,userObj.htid);
            }
            this.userStandModel.mouseEnabled = this.userStandModel.mouseChildren = false;
            CustomToolTipManager.instance.remove(this.userStandModel);
         }
      }
      
      public function setCheerNum(param1:int) : void
      {
         this.userDegreeNum.text = param1.toString();
      }
   }
}

