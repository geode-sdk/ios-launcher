import Foundation

func appLog(_ level: LogLevel, _ format: String, _ args: CVarArg...) {
    withVaList(args) { va in
        //LogUtils.log(with: level, log: format, args: va)
    }
}
